//
//  MKAFBXPButtonContentController.m
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2022/10/29.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import "MKAFBXPButtonContentController.h"

#import "MKAFBXPButtonContentModel.h"

@implementation MKAFBXPButtonContentController

- (instancetype)init {
    self = [super init];
    if (self) {
        self.protocol = [[MKAFBXPButtonContentModel alloc] init];
    }
    return self;
}

@end
