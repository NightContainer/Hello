@import ObjectiveC;
@import UIKit;

@interface LCUITweakHelper : NSObject
+ (void)registerTabBarItem:(UIViewController * (^)(void))vcBuilder
                       tag:(NSString *)tag
                tabBarText:(NSString *)tabBarText
         tabBarSystemImage:(NSString *)tabBarSystemImage;
+ (void)registerSettingsPage:(UIViewController * (^)(void))builder;
@end

@interface HelloViewController : UIViewController
@end

@implementation HelloViewController
- (void)loadView {
    UILabel *label = [UILabel new];
    label.text = @"Hello";
    label.font = [UIFont preferredFontForTextStyle:UIFontTextStyleLargeTitle];
    label.textAlignment = NSTextAlignmentCenter;
    label.backgroundColor = UIColor.systemBackgroundColor;
    self.view = label;
}
@end

__attribute__((constructor))
static void HelloInit(void) {
    Class helper = objc_getClass("LCUITweakHelper");
    [helper registerTabBarItem:^UIViewController *{
        return [HelloViewController new];
    } tag:@"com.nightcontainer.hello" tabBarText:@"Hello" tabBarSystemImage:@"hand.wave"];
    [helper registerSettingsPage:^UIViewController *{
        return [HelloViewController new];
    }];
}
