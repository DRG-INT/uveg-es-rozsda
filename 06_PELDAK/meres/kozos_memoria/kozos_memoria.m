// Van-e SharedArrayBuffer a macOS webnézetében? Használat: kozos_memoria lap.html 0|1 [cím]
// A második szám: menjen-e a két elkülönítő fejléc (COOP, COEP) a saját protokollon.
#import <Cocoa/Cocoa.h>
#import <WebKit/WebKit.h>

static BOOL fejlec = NO;
static NSData *lap = nil;

@interface Kezelo : NSObject <WKURLSchemeHandler, WKScriptMessageHandler>
@end

@implementation Kezelo
- (void)webView:(WKWebView *)w startURLSchemeTask:(id<WKURLSchemeTask>)t {
  NSMutableDictionary *h = [@{@"Content-Type" : @"text/html; charset=utf-8"} mutableCopy];
  if (fejlec) {
    h[@"Cross-Origin-Opener-Policy"] = @"same-origin";
    h[@"Cross-Origin-Embedder-Policy"] = @"require-corp";
  }
  [t didReceiveResponse:[[NSHTTPURLResponse alloc] initWithURL:t.request.URL
                                                    statusCode:200
                                                   HTTPVersion:@"HTTP/1.1"
                                                  headerFields:h]];
  [t didReceiveData:lap];
  [t didFinish];
}
- (void)webView:(WKWebView *)w stopURLSchemeTask:(id<WKURLSchemeTask>)t {
}
- (void)userContentController:(WKUserContentController *)c
      didReceiveScriptMessage:(WKScriptMessage *)m {
  printf("fejléc=%d %s\n", fejlec, [[m.body description] UTF8String]);
  fflush(stdout);
  exit(0);
}
@end

int main(int c, char **v) {
  @autoreleasepool {
    if (c < 3) {
      fprintf(stderr, "használat: %s lap.html 0|1 [cím]\n", v[0]);
      return 2;
    }
    lap = [NSData dataWithContentsOfFile:@(v[1])];
    fejlec = !strcmp(v[2], "1");
    [NSApplication sharedApplication];
    [NSApp setActivationPolicy:NSApplicationActivationPolicyProhibited];
    WKWebViewConfiguration *k = [WKWebViewConfiguration new];
    Kezelo *h = [Kezelo new];
    [k setURLSchemeHandler:h forURLScheme:@"tauri"];
    [k.userContentController addScriptMessageHandler:h name:@"ki"];
    WKWebView *w = [[WKWebView alloc] initWithFrame:NSMakeRect(0, 0, 300, 200) configuration:k];
    NSString *cim = c > 3 ? @(v[3]) : @"tauri://localhost/index.html";
    [w loadRequest:[NSURLRequest requestWithURL:[NSURL URLWithString:cim]]];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 20 * NSEC_PER_SEC), dispatch_get_main_queue(), ^{
      printf("fejléc=%d időtúllépés\n", fejlec);
      exit(1);
    });
    [NSApp run];
  }
}
