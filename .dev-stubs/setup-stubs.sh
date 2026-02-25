#!/bin/bash
set -e

STUB_DIR="$(cd "$(dirname "$0")" && pwd)"

mkdir -p "$STUB_DIR/UIKit" "$STUB_DIR/XCTest" "$STUB_DIR/Foundation" "$STUB_DIR/CoreGraphics" "$STUB_DIR/QuartzCore" "$STUB_DIR/objc"

cat > "$STUB_DIR/objc/objc.h" << 'OBJC_EOF'
#ifndef __OBJC_OBJC_H
#define __OBJC_OBJC_H
#include <stdint.h>
#include <stdbool.h>
#include <stddef.h>
typedef bool BOOL;
typedef struct objc_class *Class;
typedef struct objc_object *id;
typedef struct objc_selector *SEL;
#define YES ((BOOL)1)
#define NO  ((BOOL)0)
#define nil ((void *)0)
#define Nil ((Class)0)
typedef id (*IMP)(id, SEL, ...);
#endif
OBJC_EOF

cat > "$STUB_DIR/objc/runtime.h" << 'EOF'
#ifndef __OBJC_RUNTIME_H
#define __OBJC_RUNTIME_H
#include <objc/objc.h>
#endif
EOF

cat > "$STUB_DIR/objc/message.h" << 'EOF'
#ifndef __OBJC_MESSAGE_H
#define __OBJC_MESSAGE_H
#include <objc/objc.h>
#endif
EOF

cat > "$STUB_DIR/Availability.h" << 'EOF'
#ifndef __AVAILABILITY__
#define __AVAILABILITY__
#define __IPHONE_3_0 30000
#define __IPHONE_6_0 60000
#define __IPHONE_7_0 70000
#endif
EOF

cat > "$STUB_DIR/Foundation/Foundation.h" << 'FOUND_EOF'
#ifndef __FOUNDATION_FOUNDATION_H
#define __FOUNDATION_FOUNDATION_H
#import <objc/objc.h>
#include <stdint.h>
typedef long NSInteger;
typedef unsigned long NSUInteger;
typedef double NSTimeInterval;
@class NSString, NSArray, NSDictionary, NSBundle, NSIndexPath, NSNull;
@protocol NSObject
- (Class)class;
- (BOOL)isEqual:(id)object;
- (NSUInteger)hash;
- (id)self;
- (BOOL)respondsToSelector:(SEL)aSelector;
@end
@protocol NSCopying
- (id)copyWithZone:(void *)zone;
@end
@protocol NSCoding
- (void)encodeWithCoder:(id)aCoder;
- (id)initWithCoder:(id)aDecoder;
@end
@interface NSObject <NSObject>
+ (instancetype)alloc;
+ (instancetype)new;
- (instancetype)init;
- (void)dealloc;
+ (Class)class;
+ (BOOL)instancesRespondToSelector:(SEL)aSelector;
- (id)performSelector:(SEL)aSelector;
- (id)performSelector:(SEL)aSelector withObject:(id)object;
- (id)copy;
- (void)setValue:(id)value forKeyPath:(NSString *)keyPath;
- (id)valueForKeyPath:(NSString *)keyPath;
@end
@interface NSString : NSObject <NSCopying, NSCoding>
- (NSUInteger)length;
+ (instancetype)stringWithFormat:(NSString *)format, ...;
@end
NSString *NSStringFromClass(Class aClass);
@interface NSArray : NSObject <NSCopying>
+ (instancetype)arrayWithObjects:(id)firstObj, ...;
@end
@interface NSDictionary : NSObject <NSCopying>
@end
@interface NSBundle : NSObject
+ (NSBundle *)mainBundle;
@end
@interface NSIndexPath : NSObject <NSCopying>
+ (NSIndexPath *)indexPathForRow:(NSInteger)row inSection:(NSInteger)section;
@property (nonatomic, readonly) NSInteger row;
@property (nonatomic, readonly) NSInteger section;
@end
@interface NSNull : NSObject
+ (NSNull *)null;
@end
@interface NSValue : NSObject <NSCopying>
@end
@interface NSNumber : NSValue
+ (NSNumber *)numberWithInt:(int)value;
+ (NSNumber *)numberWithFloat:(float)value;
+ (NSNumber *)numberWithDouble:(double)value;
+ (NSNumber *)numberWithBool:(BOOL)value;
@end
void NSLog(NSString *format, ...);
#define NS_ENUM(_type, _name) enum _name : _type _name; enum _name : _type
#endif
FOUND_EOF

cat > "$STUB_DIR/CoreGraphics/CoreGraphics.h" << 'CG_EOF'
#ifndef __COREGRAPHICS_COREGRAPHICS_H
#define __COREGRAPHICS_COREGRAPHICS_H
#include <stdbool.h>
typedef double CGFloat;
typedef struct CGPoint { CGFloat x; CGFloat y; } CGPoint;
typedef struct CGSize { CGFloat width; CGFloat height; } CGSize;
typedef struct CGRect { CGPoint origin; CGSize size; } CGRect;
typedef const struct __attribute__((objc_bridge(id))) CGColor *CGColorRef;
typedef const struct __attribute__((objc_bridge(id))) CGPath *CGPathRef;
typedef struct __attribute__((objc_bridge_mutable(id))) CGPath *CGMutablePathRef;
typedef int CGLineCap;
typedef int CGLineJoin;
#define kCGLineCapRound 1
#define kCGLineJoinMiter 0
CGRect CGPathGetBoundingBox(CGPathRef path);
CGPathRef CGPathCreateCopyByStrokingPath(CGPathRef path, const void *transform,
    CGFloat lineWidth, CGLineCap lineCap, CGLineJoin lineJoin, CGFloat miterLimit);
CGMutablePathRef CGPathCreateMutable(void);
void CGPathMoveToPoint(CGMutablePathRef path, const void *m, CGFloat x, CGFloat y);
void CGPathAddLineToPoint(CGMutablePathRef path, const void *m, CGFloat x, CGFloat y);
void CGPathAddCurveToPoint(CGMutablePathRef path, const void *m,
    CGFloat cp1x, CGFloat cp1y, CGFloat cp2x, CGFloat cp2y, CGFloat x, CGFloat y);
static inline CGPoint CGPointMake(CGFloat x, CGFloat y) {
    CGPoint p; p.x = x; p.y = y; return p;
}
static inline CGRect CGRectMake(CGFloat x, CGFloat y, CGFloat w, CGFloat h) {
    CGRect r; r.origin.x = x; r.origin.y = y; r.size.width = w; r.size.height = h; return r;
}
#endif
CG_EOF

cat > "$STUB_DIR/QuartzCore/QuartzCore.h" << 'QC_EOF'
#ifndef __QUARTZCORE_QUARTZCORE_H
#define __QUARTZCORE_QUARTZCORE_H
#import <Foundation/Foundation.h>
#import <CoreGraphics/CoreGraphics.h>
typedef struct CATransform3D {
    CGFloat m11, m12, m13, m14;
    CGFloat m21, m22, m23, m24;
    CGFloat m31, m32, m33, m34;
    CGFloat m41, m42, m43, m44;
} CATransform3D;
extern const CATransform3D CATransform3DIdentity;
extern NSString *const kCAFillModeBackwards;
extern NSString *const kCALineCapRound;
extern NSString *const kCALineJoinMiter;
typedef double CFTimeInterval;
CATransform3D CATransform3DMakeTranslation(CGFloat tx, CGFloat ty, CGFloat tz);
CATransform3D CATransform3DRotate(CATransform3D t, CGFloat angle, CGFloat x, CGFloat y, CGFloat z);
double CACurrentMediaTime(void);
@interface CALayer : NSObject <NSCopying>
@property CGPoint position;
@property CGPoint anchorPoint;
@property CGRect bounds;
@property (copy) NSString *fillMode;
- (id)presentationLayer;
- (void)addSublayer:(CALayer *)layer;
- (void)addAnimation:(id)anim forKey:(NSString *)key;
- (void)setValue:(id)value forKeyPath:(NSString *)keyPath;
- (id)valueForKeyPath:(NSString *)keyPath;
@end
@interface CAShapeLayer : CALayer
@property CGPathRef path;
@property CGColorRef fillColor;
@property CGColorRef strokeColor;
@property CGFloat lineWidth;
@property CGFloat miterLimit;
@property (copy) NSString *lineCap;
@property BOOL masksToBounds;
@property CGFloat strokeStart;
@property CGFloat strokeEnd;
@end
@interface CAAnimation : NSObject <NSCopying>
@property (copy) NSString *fillMode;
@property CFTimeInterval duration;
@property CFTimeInterval beginTime;
@end
@interface CABasicAnimation : CAAnimation
@property (copy) NSString *keyPath;
@property (strong) id fromValue;
@property (strong) id toValue;
@property (strong) id timingFunction;
+ (instancetype)animationWithKeyPath:(NSString *)path;
@end
@interface CAMediaTimingFunction : NSObject
+ (instancetype)functionWithControlPoints:(float)c1x :(float)c1y :(float)c2x :(float)c2y;
@end
#endif
QC_EOF

cat > "$STUB_DIR/UIKit/UIKit.h" << 'UIK_EOF'
#ifndef __UIKIT_UIKIT_H
#define __UIKIT_UIKIT_H
#import <Foundation/Foundation.h>
#import <CoreGraphics/CoreGraphics.h>
#import <QuartzCore/QuartzCore.h>
@class UIWindow, UIScreen, UIColor, UIStoryboard, UIViewController, UITableViewController;
@class UIButton, UIControl, UIView, UITableViewCell, UITableView;
@class UIApplication, UINavigationController;
typedef NS_ENUM(NSInteger, UIStatusBarStyle) {
    UIStatusBarStyleDefault = 0,
    UIStatusBarStyleLightContent = 1
};
typedef NS_ENUM(NSInteger, UITableViewStyle) {
    UITableViewStylePlain = 0,
    UITableViewStyleGrouped = 1
};
typedef NS_ENUM(NSInteger, UITableViewCellEditingStyle) {
    UITableViewCellEditingStyleNone = 0,
    UITableViewCellEditingStyleDelete = 1,
    UITableViewCellEditingStyleInsert = 2
};
typedef NS_ENUM(NSInteger, UITableViewRowAnimation) {
    UITableViewRowAnimationFade = 0
};
#ifndef IBOutlet
#define IBOutlet
#endif
#ifndef IBAction
#define IBAction void
#endif
@interface NSObject (UIKitAdditions)
- (void)awakeFromNib;
@end
int UIApplicationMain(int argc, char *argv[], NSString *principalClassName, NSString *delegateClassName);
@interface NSValue (QuartzCore)
+ (NSValue *)valueWithCATransform3D:(CATransform3D)t;
@end
@interface UIResponder : NSObject
@end
@interface UIView : UIResponder
@property (nonatomic, strong) UIColor *backgroundColor;
@property (nonatomic, readonly, strong) CALayer *layer;
- (instancetype)initWithFrame:(CGRect)frame;
@end
@interface UIControl : UIView
@end
@interface UIButton : UIControl
@end
@interface UINavigationItem : NSObject
@property (nonatomic, strong) id rightBarButtonItem;
@end
@interface UIViewController : UIResponder
@property (nonatomic, strong) UIView *view;
@property (nonatomic, strong) UINavigationItem *navigationItem;
- (instancetype)initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil;
- (void)viewDidLoad;
- (void)didReceiveMemoryWarning;
@end
@interface UITableViewController : UIViewController
@property (nonatomic) BOOL clearsSelectionOnViewWillAppear;
- (instancetype)initWithStyle:(UITableViewStyle)style;
@end
@interface UITableViewCell : UIView
@end
@interface UITableView : UIView
- (void)deleteRowsAtIndexPaths:(NSArray *)indexPaths withRowAnimation:(UITableViewRowAnimation)animation;
- (UITableViewCell *)dequeueReusableCellWithIdentifier:(NSString *)identifier forIndexPath:(NSIndexPath *)indexPath;
- (void)registerClass:(Class)cellClass forCellReuseIdentifier:(NSString *)identifier;
@end
@interface UIScreen : NSObject
+ (UIScreen *)mainScreen;
- (CGRect)bounds;
@end
@interface UIColor : NSObject
+ (UIColor *)whiteColor;
+ (UIColor *)colorWithRed:(CGFloat)red green:(CGFloat)green blue:(CGFloat)blue alpha:(CGFloat)alpha;
@property (nonatomic, readonly) CGColorRef CGColor;
@end
@interface UIWindow : UIView
- (instancetype)initWithFrame:(CGRect)frame;
@property (nonatomic, strong) UIViewController *rootViewController;
- (void)makeKeyAndVisible;
@end
@interface UIApplication : NSObject
+ (UIApplication *)sharedApplication;
- (void)setStatusBarStyle:(UIStatusBarStyle)style;
@end
@interface UIStoryboard : NSObject
+ (UIStoryboard *)storyboardWithName:(NSString *)name bundle:(NSBundle *)bundleOrNil;
- (UIViewController *)instantiateInitialViewController;
@end
@protocol UIApplicationDelegate <NSObject>
@optional
@property (nonatomic, strong) UIWindow *window;
- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions;
- (void)applicationWillResignActive:(UIApplication *)application;
- (void)applicationDidEnterBackground:(UIApplication *)application;
- (void)applicationWillEnterForeground:(UIApplication *)application;
- (void)applicationDidBecomeActive:(UIApplication *)application;
- (void)applicationWillTerminate:(UIApplication *)application;
@end
@interface UINavigationController : UIViewController
@end
@interface UIStoryboardSegue : NSObject
- (UIViewController *)destinationViewController;
@end
#endif
UIK_EOF

cat > "$STUB_DIR/XCTest/XCTest.h" << 'XCT_EOF'
#ifndef __XCTEST_XCTEST_H
#define __XCTEST_XCTEST_H
#import <Foundation/Foundation.h>
@interface XCTestCase : NSObject
- (void)setUp;
- (void)tearDown;
@end
#define XCTFail(fmt, ...) do { NSLog(@"XCTEST FAIL: " fmt, ##__VA_ARGS__); } while(0)
#define XCTAssertTrue(expr, ...) do { if (!(expr)) { NSLog(@"XCTEST ASSERT FAILED"); } } while(0)
#define XCTAssertEqual(a, b, ...) do { if ((a) != (b)) { NSLog(@"XCTEST ASSERT EQUAL FAILED"); } } while(0)
#define XCTAssertNil(expr, ...) do { if ((expr) != nil) { NSLog(@"XCTEST ASSERT NIL FAILED"); } } while(0)
#endif
XCT_EOF

echo "Stubs generated successfully."
