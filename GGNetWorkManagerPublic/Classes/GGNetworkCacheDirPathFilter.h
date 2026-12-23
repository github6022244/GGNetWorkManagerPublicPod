//
//  MRCacheDirPathFilter.h
//  RKZhiChengYun
//
//  Created by GG on 2020/11/14.
//

#import <Foundation/Foundation.h>

#ifdef SWIFT_PACKAGE
// SPM：头文件平铺，去掉模块目录前缀
#import <YTKNetworkConfig.h>
#import <YTKBaseRequest.h>
#else
// CocoaPods：保留pod模块路径前缀
#import <GGYTKNetwork/YTKNetworkConfig.h>
#import <GGYTKNetwork/YTKBaseRequest.h>
#endif


NS_ASSUME_NONNULL_BEGIN

@interface GGNetworkCacheDirPathFilter : NSObject<YTKCacheDirPathFilterProtocol>

- (NSString *)filterCacheDirPath:(NSString *)originPath withRequest:(YTKBaseRequest *)request;

@end

NS_ASSUME_NONNULL_END
