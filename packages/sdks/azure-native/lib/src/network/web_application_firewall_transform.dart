import 'package:pulumi/pulumi.dart' as pulumi;

/// Transforms applied before matching.
enum WebApplicationFirewallTransform(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUppercase("Uppercase"),
  valueLowercase("Lowercase"),
  valueTrim("Trim"),
  valueUrlDecode("UrlDecode"),
  valueUrlEncode("UrlEncode"),
  valueRemoveNulls("RemoveNulls"),
  valueHtmlEntityDecode("HtmlEntityDecode");

  static WebApplicationFirewallTransform fromValue(String value) =>
      switch (value) {
        "Uppercase" => .valueUppercase,
        "Lowercase" => .valueLowercase,
        "Trim" => .valueTrim,
        "UrlDecode" => .valueUrlDecode,
        "UrlEncode" => .valueUrlEncode,
        "RemoveNulls" => .valueRemoveNulls,
        "HtmlEntityDecode" => .valueHtmlEntityDecode,
        _ => throw ArgumentError(
          'Unknown WebApplicationFirewallTransform value: $value',
        ),
      };
}
