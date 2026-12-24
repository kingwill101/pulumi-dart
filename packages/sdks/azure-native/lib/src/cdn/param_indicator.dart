import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the purpose of the parameter
enum ParamIndicator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  expires("Expires"),
  keyId("KeyId"),
  signature("Signature");

  static ParamIndicator fromValue(String value) => switch (value) {
    "Expires" => .expires,
    "KeyId" => .keyId,
    "Signature" => .signature,
    _ => throw ArgumentError('Unknown ParamIndicator value: $value'),
  };
}
