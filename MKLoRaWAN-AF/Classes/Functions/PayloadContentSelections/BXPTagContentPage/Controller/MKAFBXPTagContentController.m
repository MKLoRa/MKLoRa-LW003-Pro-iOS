//
//  MKAFBXPTagContentController.m
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2022/10/29.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import "MKAFBXPTagContentController.h"

#import "MKAFBXPTagContentModel.h"

@implementation MKAFBXPTagContentController

- (instancetype)init {
    self = [super init];
    if (self) {
        self.protocol = [[MKAFBXPTagContentModel alloc] init];
    }
    return self;
}

@end
