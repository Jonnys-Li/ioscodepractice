//
//  FileUploadHelper.m
//  NetWork - Day37-38 文件上传
//

#import "FileUploadHelper.h"

@implementation FileUploadHelper

+ (NSString *)randomBoundary {
    return [NSString stringWithFormat:@"Boundary-%@", [[NSUUID UUID] UUIDString]];
}

+ (NSData *)multipartBodyWithFileData:(NSData *)fileData fileKey:(NSString *)fileKey fileName:(NSString *)fileName boundary:(NSString *)boundary {
    NSMutableData *body = [NSMutableData data];
    [body appendData:[[NSString stringWithFormat:@"--%@\r\n", boundary] dataUsingEncoding:NSUTF8StringEncoding]];
    [body appendData:[[NSString stringWithFormat:@"Content-Disposition: form-data; name=\"%@\"; filename=\"%@\"\r\n", fileKey, fileName] dataUsingEncoding:NSUTF8StringEncoding]];
    [body appendData:[@"Content-Type: application/octet-stream\r\n\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    [body appendData:fileData];
    [body appendData:[@"\r\n" dataUsingEncoding:NSUTF8StringEncoding]];
    [body appendData:[[NSString stringWithFormat:@"--%@--\r\n", boundary] dataUsingEncoding:NSUTF8StringEncoding]];
    return body;
}

+ (void)uploadData:(NSData *)data toURL:(NSURL *)uploadURL fileKey:(NSString *)fileKey fileName:(NSString *)fileName completion:(void (^)(NSData * _Nullable, NSHTTPURLResponse * _Nullable, NSError * _Nullable))completion {
    if (!uploadURL || !completion) return;
    NSString *boundary = [self randomBoundary];
    NSData *body = [self multipartBodyWithFileData:data fileKey:fileKey fileName:fileName boundary:boundary];
    NSMutableURLRequest *request = [NSMutableURLRequest requestWithURL:uploadURL];
    request.HTTPMethod = @"POST";
    [request setValue:[NSString stringWithFormat:@"multipart/form-data; boundary=%@", boundary] forHTTPHeaderField:@"Content-Type"];
    [request setValue:[@(body.length) stringValue] forHTTPHeaderField:@"Content-Length"];
    request.HTTPBody = body;
    NSURLSessionDataTask *task = [[NSURLSession sharedSession] dataTaskWithRequest:request completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        dispatch_async(dispatch_get_main_queue(), ^{
            completion(data, (NSHTTPURLResponse *)response, error);
        });
    }];
    [task resume];
}

+ (void)uploadFileURL:(NSURL *)fileURL toURL:(NSURL *)uploadURL fileKey:(NSString *)fileKey fileName:(NSString *)fileName completion:(void (^)(NSData * _Nullable, NSHTTPURLResponse * _Nullable, NSError * _Nullable))completion {
    NSData *data = [NSData dataWithContentsOfURL:fileURL];
    if (!data) {
        if (completion) completion(nil, nil, [NSError errorWithDomain:@"FileUploadHelper" code:-1 userInfo:@{ NSLocalizedDescriptionKey: @"无法读取文件" }]);
        return;
    }
    NSString *name = fileName.length > 0 ? fileName : fileURL.lastPathComponent;
    [self uploadData:data toURL:uploadURL fileKey:fileKey fileName:name completion:completion];
}

@end
