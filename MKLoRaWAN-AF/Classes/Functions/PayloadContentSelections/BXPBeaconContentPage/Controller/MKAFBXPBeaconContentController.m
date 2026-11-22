//
//  MKAFBXPBeaconContentController.m
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2022/10/29.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import "MKAFBXPBeaconContentController.h"

#import "MKAFBXPBeaconContentModel.h"

@implementation MKAFBXPBeaconContentController

- (instancetype)init {
    self = [super init];
    if (self) {
        self.protocol = [[MKAFBXPBeaconContentModel alloc] init];
    }
    return self;
}

@end
