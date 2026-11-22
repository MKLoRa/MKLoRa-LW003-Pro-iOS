//
//  MKAFBXPTHContentController.m
//  MKLoRaWAN-AF_Example
//
//  Created by aa on 2022/10/29.
//  Copyright © 2022 aadyx2007@163.com. All rights reserved.
//

#import "MKAFBXPTHContentController.h"

#import "MKAFBXPTHContentModel.h"

@implementation MKAFBXPTHContentController

- (instancetype)init {
    self = [super init];
    if (self) {
        self.protocol = [[MKAFBXPTHContentModel alloc] init];
    }
    return self;
}

@end
