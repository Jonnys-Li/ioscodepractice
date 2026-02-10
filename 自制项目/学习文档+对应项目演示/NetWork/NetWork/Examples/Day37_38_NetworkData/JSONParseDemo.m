//
//  JSONParseDemo.m
//  NetWork - Day37-38 JSON 解析
//

#import "JSONParseDemo.h"

@implementation JSONParseDemo

+ (id)jsonObjectWithData:(NSData *)data error:(NSError **)error {
    if (!data || data.length == 0) {
        if (error) *error = [NSError errorWithDomain:@"JSONParseDemo" code:-1 userInfo:@{ NSLocalizedDescriptionKey: @"data 为空" }];
        return nil;
    }
    return [NSJSONSerialization JSONObjectWithData:data options:kNilOptions error:error];
}

+ (void)fetchJSONFromURL:(NSURL *)url completion:(void (^)(NSDictionary * _Nullable, NSError * _Nullable))completion {
    if (!url || !completion) return;
    NSURLSessionDataTask *task = [[NSURLSession sharedSession] dataTaskWithURL:url completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        if (error) {
            dispatch_async(dispatch_get_main_queue(), ^{ completion(nil, error); });
            return;
        }
        NSError *parseError = nil;
        id obj = [self jsonObjectWithData:data error:&parseError];
        NSDictionary *dict = nil;
        if ([obj isKindOfClass:[NSDictionary class]]) {
            dict = (NSDictionary *)obj;
        } else if ([obj isKindOfClass:[NSArray class]]) {
            dict = @{ @"list": obj };
        }
        dispatch_async(dispatch_get_main_queue(), ^{
            completion(dict, parseError);
        });
    }];
    [task resume];
}

@end
