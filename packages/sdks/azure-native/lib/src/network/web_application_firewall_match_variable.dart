import 'package:pulumi/pulumi.dart' as pulumi;

/// Match Variable.
enum WebApplicationFirewallMatchVariable(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRemoteAddr("RemoteAddr"),
  valueRequestMethod("RequestMethod"),
  valueQueryString("QueryString"),
  valuePostArgs("PostArgs"),
  valueRequestUri("RequestUri"),
  valueRequestHeaders("RequestHeaders"),
  valueRequestBody("RequestBody"),
  valueRequestCookies("RequestCookies");

  static WebApplicationFirewallMatchVariable fromValue(String value) =>
      switch (value) {
        "RemoteAddr" => .valueRemoteAddr,
        "RequestMethod" => .valueRequestMethod,
        "QueryString" => .valueQueryString,
        "PostArgs" => .valuePostArgs,
        "RequestUri" => .valueRequestUri,
        "RequestHeaders" => .valueRequestHeaders,
        "RequestBody" => .valueRequestBody,
        "RequestCookies" => .valueRequestCookies,
        _ => throw ArgumentError(
          'Unknown WebApplicationFirewallMatchVariable value: $value',
        ),
      };
}
