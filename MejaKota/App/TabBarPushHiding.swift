import ObjectiveC
import UIKit

// SwiftUI animates the tab bar after the page move, so the two motions finish apart.
// Hiding the bar before the push leaves one page transition.
enum TabBarPushHiding {
    private typealias PushFunction = @convention(c) (AnyObject, Selector, UIViewController, Bool) -> Void
    private typealias PopFunction = @convention(c) (AnyObject, Selector, Bool) -> UIViewController?

    private static let pushSelector = #selector(UINavigationController.pushViewController(_:animated:))
    private static let popSelector = #selector(UINavigationController.popViewController(animated:))
    private static var pushImplementation: IMP?
    private static var popImplementation: IMP?

    static func install() {
        guard pushImplementation == nil else { return }
        pushImplementation = replace(
            pushSelector,
            with: #selector(UINavigationController.meja_pushViewController(_:animated:))
        )
        popImplementation = replace(
            popSelector,
            with: #selector(UINavigationController.meja_popViewController(animated:))
        )
    }

    fileprivate static func push(
        _ navigationController: UINavigationController,
        viewController: UIViewController,
        animated: Bool
    ) {
        guard let pushImplementation else { return }
        let function = unsafeBitCast(pushImplementation, to: PushFunction.self)
        function(navigationController, pushSelector, viewController, animated)
    }

    fileprivate static func pop(
        _ navigationController: UINavigationController,
        animated: Bool
    ) -> UIViewController? {
        guard let popImplementation else { return nil }
        let function = unsafeBitCast(popImplementation, to: PopFunction.self)
        return function(navigationController, popSelector, animated)
    }

    fileprivate static func setTabBarHidden(_ hidden: Bool, on navigationController: UINavigationController) {
        UIView.performWithoutAnimation {
            navigationController.tabBarController?.setTabBarHidden(hidden, animated: false)
        }
    }

    private static func replace(_ original: Selector, with replacement: Selector) -> IMP? {
        guard let originalMethod = class_getInstanceMethod(UINavigationController.self, original),
              let replacementMethod = class_getInstanceMethod(UINavigationController.self, replacement) else {
            return nil
        }
        let implementation = method_getImplementation(originalMethod)
        method_setImplementation(originalMethod, method_getImplementation(replacementMethod))
        return implementation
    }
}

extension UINavigationController {
    @objc fileprivate func meja_pushViewController(_ viewController: UIViewController, animated: Bool) {
        let hidesTabBar = !viewControllers.isEmpty
        if hidesTabBar {
            viewController.hidesBottomBarWhenPushed = true
            TabBarPushHiding.setTabBarHidden(true, on: self)
        }
        TabBarPushHiding.push(self, viewController: viewController, animated: animated)
    }

    @objc fileprivate func meja_popViewController(animated: Bool) -> UIViewController? {
        let revealsTabBar = viewControllers.count <= 2
        if revealsTabBar {
            TabBarPushHiding.setTabBarHidden(false, on: self)
        }
        let popped = TabBarPushHiding.pop(self, animated: animated)
        if revealsTabBar, let coordinator = transitionCoordinator {
            coordinator.animate(alongsideTransition: nil) { context in
                if context.isCancelled {
                    TabBarPushHiding.setTabBarHidden(true, on: self)
                }
            }
        }
        return popped
    }
}
