import 'package:pulumi/pulumi.dart' as pulumi;

/// Minimum version of Ssl protocol to be supported on application gateway.
enum ApplicationGatewaySslProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTLSv10("TLSv1_0"),
  valueTLSv11("TLSv1_1"),
  valueTLSv12("TLSv1_2"),
  valueTLSv13("TLSv1_3");

  static ApplicationGatewaySslProtocol fromValue(String value) =>
      switch (value) {
        "TLSv1_0" => .valueTLSv10,
        "TLSv1_1" => .valueTLSv11,
        "TLSv1_2" => .valueTLSv12,
        "TLSv1_3" => .valueTLSv13,
        _ => throw ArgumentError(
          'Unknown ApplicationGatewaySslProtocol value: $value',
        ),
      };
}
