//
//  MKAFAboutModel.m
//  MKLoRaWAN-AF
//
//  Created by aa on 2026/11/22.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKAFAboutModel.h"

#import "MKMacroDefines.h"

@implementation MKAFAboutModel

- (instancetype)init {
    if (self = [super init]) {
        self.appName = @"LW003-B PRO";
        self.appVersionLabel = @"APP Version:1.0.6";
        self.firmwareLabel = @"FW Version:1.0";
    }
    return self;
}

- (UIImage *)aboutIcon {
    return LOADICON(@"MKLoRaWAN-AF", @"MKAFAboutModel", @"af_aboutIcon.png");
}

- (UIImage *)bottomIcon {
    return LOADICON(@"MKLoRaWAN-AF", @"MKAFAboutModel", @"af_aboutBottomIcon.png");
}

@end
