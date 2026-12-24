import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines the key to enforce the rate_limit_threshold on. Possible values are: - ALL: A single rate limit threshold is applied to all the requests matching this rule. This is the default value if "enforceOnKeyConfigs" is not configured. - IP: The source IP address of the request is the key. Each IP has this limit enforced separately. - HTTP_HEADER: The value of the HTTP header whose name is configured under "enforceOnKeyName". The key value is truncated to the first 128 bytes of the header value. If no such header is present in the request, the key type defaults to ALL. - XFF_IP: The first IP address (i.e. the originating client IP address) specified in the list of IPs under X-Forwarded-For HTTP header. If no such header is present or the value is not a valid IP, the key defaults to the source IP address of the request i.e. key type IP. - HTTP_COOKIE: The value of the HTTP cookie whose name is configured under "enforceOnKeyName". The key value is truncated to the first 128 bytes of the cookie value. If no such cookie is present in the request, the key type defaults to ALL. - HTTP_PATH: The URL path of the HTTP request. The key value is truncated to the first 128 bytes. - SNI: Server name indication in the TLS session of the HTTPS request. The key value is truncated to the first 128 bytes. The key type defaults to ALL on a HTTP session. - REGION_CODE: The country/region from which the request originates.
enum SecurityPolicyRuleRateLimitOptionsEnforceOnKeyConfigEnforceOnKeyTypeComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  all("ALL"),
  allIps("ALL_IPS"),
  httpCookie("HTTP_COOKIE"),
  httpHeader("HTTP_HEADER"),
  httpPath("HTTP_PATH"),
  ip("IP"),
  regionCode("REGION_CODE"),
  sni("SNI"),
  xffIp("XFF_IP");

  static SecurityPolicyRuleRateLimitOptionsEnforceOnKeyConfigEnforceOnKeyTypeComputeBeta
  fromValue(String value) => switch (value) {
    "ALL" => .all,
    "ALL_IPS" => .allIps,
    "HTTP_COOKIE" => .httpCookie,
    "HTTP_HEADER" => .httpHeader,
    "HTTP_PATH" => .httpPath,
    "IP" => .ip,
    "REGION_CODE" => .regionCode,
    "SNI" => .sni,
    "XFF_IP" => .xffIp,
    _ => throw ArgumentError(
      'Unknown SecurityPolicyRuleRateLimitOptionsEnforceOnKeyConfigEnforceOnKeyTypeComputeBeta value: $value',
    ),
  };
}
