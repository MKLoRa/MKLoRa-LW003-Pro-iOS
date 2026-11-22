//
//  MKAFPayloadContentModel.m
//  MKLoRaWAN-AF
//

#import "MKAFPayloadContentModel.h"

#import "MKAFBeaconContentController.h"
#import "MKAFBXPAccContentController.h"
#import "MKAFBXPBeaconContentController.h"
#import "MKAFBXPButtonContentController.h"
#import "MKAFBXPInfoContentController.h"
#import "MKAFBXPTagContentController.h"
#import "MKAFBXPTHContentController.h"
#import "MKAFPirContentController.h"
#import "MKAFTofContentController.h"
#import "MKAFNanoBeaconContentController.h"
#import "MKAFOtherTypeContentController.h"
#import "MKAFTLMContentController.h"
#import "MKAFUIDContentController.h"
#import "MKAFURLContentController.h"

#import "MKAFConnectModel.h"

@implementation MKAFPayloadContentModel

- (UIViewController *)beaconContentViewController {
    return [[MKAFBeaconContentController alloc] init];
}

- (UIViewController *)uidContentViewController {
    return [[MKAFUIDContentController alloc] init];
}

- (UIViewController *)urlContentViewController {
    return [[MKAFURLContentController alloc] init];
}

- (UIViewController *)tlmContentViewController {
    return [[MKAFTLMContentController alloc] init];
}

- (UIViewController *)bxpBeaconContentViewController {
    return [[MKAFBXPBeaconContentController alloc] init];
}

- (UIViewController *)bxpInfoContentViewController {
    return [[MKAFBXPInfoContentController alloc] init];
}

- (UIViewController *)bxpAccContentViewController {
    return [[MKAFBXPAccContentController alloc] init];
}

- (UIViewController *)bxpTHContentViewController {
    return [[MKAFBXPTHContentController alloc] init];
}

- (UIViewController *)bxpButtonContentViewController {
    return [[MKAFBXPButtonContentController alloc] init];
}

- (UIViewController *)bxpTagContentViewController {
    return [[MKAFBXPTagContentController alloc] init];
}

- (UIViewController *)otherContentViewController {
    return [[MKAFOtherTypeContentController alloc] init];
}

- (UIViewController *)tofContentViewController {
    return [[MKAFTofContentController alloc] init];
}

- (UIViewController *)pirContentViewController {
    return [[MKAFPirContentController alloc] init];
}

- (UIViewController *)nanoBeaconContentViewController {
    return [[MKAFNanoBeaconContentController alloc] init];
}

- (BOOL)payloadContentPageShowNanoBeacon {
    return [MKAFConnectModel shared].isV103Later;
}

@end
