//
//  RCTFabricImage.m
//  FabricTraining
//
//  Created by Kamil Dogan on 23/10/2025.
//

#import "RCTImageNative.h"
#import <react/renderer/components/FabricTrainingNativeSpec/ComponentDescriptors.h>
#import <react/renderer/components/FabricTrainingNativeSpec/EventEmitters.h>
#import <react/renderer/components/FabricTrainingNativeSpec/Props.h>
#import <react/renderer/components/FabricTrainingNativeSpec/RCTComponentViewHelpers.h>
#import "ImageNativeSwiftBridge.h"

using namespace facebook::react;

@interface RCTImageNative () <RCTImageNativeViewProtocol>

@end

@implementation RCTImageNative {
  UIView *_innerView;
  ImageNativeSwiftBridge *_swiftImage;
}

- (instancetype)init
{
  if(self = [super init]) {
    _innerView = [[UIView alloc] init];
    _swiftImage = [[ImageNativeSwiftBridge alloc] initWithFrame:CGRectZero];
    _innerView.backgroundColor = UIColor.systemTealColor;
    [self addSubview:_innerView];
    [self addSubview:_swiftImage];
  }
  return self;
}

- (void)layoutSubviews
{
  [super layoutSubviews];
  CGRect screenBounds = [UIScreen mainScreen].bounds;
  _innerView.frame = screenBounds;
  _swiftImage.frame = screenBounds;
}

- (void)setColor:(NSString *)color
{
  NSLog(@"here is the color %@", color);
  if ([color isEqualToString:@"red"]) {
    _innerView.backgroundColor = UIColor.redColor;
  } else if ([color isEqualToString:@"green"]) {
    _innerView.backgroundColor = UIColor.greenColor;
  } else {
    _innerView.backgroundColor = UIColor.grayColor;
  }
}

- (const ImageNativeEventEmitter &)eventEmitter
{
  return static_cast<const ImageNativeEventEmitter &>(*_eventEmitter);
}

+ (ComponentDescriptorProvider)componentDescriptorProvider
{
  return concreteComponentDescriptorProvider<ImageNativeComponentDescriptor>();
}

@end

@interface RCTImageNative (ComponentViewProtocol) <RCTComponentViewProtocol>
@end

@implementation RCTImageNative (ComponentViewProtocol)
- (void)handleCommand:(const NSString *)commandName args:(const NSArray *)args {
  if ([commandName isEqualToString:@"setColor"]) {
    NSLog(@"setColor");
    if (args.count > 0 && [args[0] isKindOfClass:NSString.class]) {
      NSString *color = args[0];
      [self setColor:color];
    } else {
      NSLog(@"setColor called without valid string argument.");
    }
  }
  if ([commandName isEqualToString:@"setImageUrl"] &&
    args.count > 0 && [args[0] isKindOfClass:NSString.class]) {
    NSLog(@"here is the image %@", args[0]);
    [_swiftImage setImageURL:args[0]];
  }
}

@end
