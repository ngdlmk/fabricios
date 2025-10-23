//
//  ImageNativeSwift.m
//  FabricTraining
//
//  Created by Kamil Dogan on 23/10/2025.
//

#import "ImageNativeSwiftBridge.h"
#import "FabricTraining-Swift.h"

@implementation ImageNativeSwiftBridge {
  ImageNativeSwift *_imageView;
}

- (instancetype)initWithFrame:(CGRect)frame {
  if (self = [super initWithFrame:frame]) {
    _imageView = [[ImageNativeSwift alloc] initWithFrame:frame];
    [self addSubview:_imageView];
  }
  return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    _imageView.frame = self.bounds;
}

- (void)setImageURL:(NSString *)url {
  [_imageView setImageURL:url];
}

@end

