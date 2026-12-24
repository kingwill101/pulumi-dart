import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of Ssl Policy.
enum ApplicationGatewaySslPolicyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePredefined("Predefined"),
  valueCustom("Custom"),
  valueCustomV2("CustomV2");

  static ApplicationGatewaySslPolicyType fromValue(String value) =>
      switch (value) {
        "Predefined" => .valuePredefined,
        "Custom" => .valueCustom,
        "CustomV2" => .valueCustomV2,
        _ => throw ArgumentError(
          'Unknown ApplicationGatewaySslPolicyType value: $value',
        ),
      };
}
