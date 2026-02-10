//
//  KeychainHelper.m
//  NetWork - Day30-31 本地存储示例
//

#import "KeychainHelper.h"
#import <Security/Security.h>

@implementation KeychainHelper

+ (NSMutableDictionary *)baseQueryWithService:(NSString *)service account:(NSString *)account {
    NSMutableDictionary *query = [NSMutableDictionary dictionary];
    query[(__bridge id)kSecClass] = (__bridge id)kSecClassGenericPassword;
    query[(__bridge id)kSecAttrService] = service;
    query[(__bridge id)kSecAttrAccount] = account;
    return query;
}

+ (BOOL)saveString:(NSString *)value forService:(NSString *)service account:(NSString *)account {
    if (!value || !service.length || !account.length) return NO;
    NSData *data = [value dataUsingEncoding:NSUTF8StringEncoding];
    return [self saveData:data forService:service account:account];
}

+ (NSString *)stringForService:(NSString *)service account:(NSString *)account {
    NSData *data = [self dataForService:service account:account];
    if (!data) return nil;
    return [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
}

+ (BOOL)deleteForService:(NSString *)service account:(NSString *)account {
    if (!service.length || !account.length) return NO;
    NSMutableDictionary *query = [self baseQueryWithService:service account:account];
    OSStatus status = SecItemDelete((__bridge CFDictionaryRef)query);
    return (status == errSecSuccess || status == errSecItemNotFound);
}

+ (BOOL)saveData:(NSData *)data forService:(NSString *)service account:(NSString *)account {
    if (!data || !service.length || !account.length) return NO;
    [self deleteForService:service account:account];
    NSMutableDictionary *query = [self baseQueryWithService:service account:account];
    query[(__bridge id)kSecValueData] = data;
    query[(__bridge id)kSecAttrAccessible] = (__bridge id)kSecAttrAccessibleWhenUnlockedThisDeviceOnly;
    OSStatus status = SecItemAdd((__bridge CFDictionaryRef)query, NULL);
    if (status != errSecSuccess) {
        NSLog(@"KeychainHelper saveData error: %d", (int)status);
        return NO;
    }
    return YES;
}

+ (NSData *)dataForService:(NSString *)service account:(NSString *)account {
    if (!service.length || !account.length) return nil;
    NSMutableDictionary *query = [self baseQueryWithService:service account:account];
    query[(__bridge id)kSecReturnData] = @YES;
    query[(__bridge id)kSecMatchLimit] = (__bridge id)kSecMatchLimitOne;
    CFTypeRef result = NULL;
    OSStatus status = SecItemCopyMatching((__bridge CFDictionaryRef)query, &result);
    if (status != errSecSuccess || !result) return nil;
    return (__bridge_transfer NSData *)result;
}

@end
