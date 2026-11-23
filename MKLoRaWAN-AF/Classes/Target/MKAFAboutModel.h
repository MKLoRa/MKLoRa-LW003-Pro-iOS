//
//  MKAFAboutModel.h
//  MKLoRaWAN-AF
//
//  Created by aa on 2026/11/22.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

#import "MKLoRaAboutPageProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKAFAboutModel : NSObject <MKLoRaAboutPageProtocol>

@property (nonatomic, copy) NSString *appName;

@property (nonatomic, copy) NSString *appVersionLabel;

@property (nonatomic, copy) NSString *firmwareLabel;

@property (nonatomic, strong, nullable) UIImage *aboutIcon;

@property (nonatomic, strong, nullable) UIImage *bottomIcon;

@end

NS_ASSUME_NONNULL_END
