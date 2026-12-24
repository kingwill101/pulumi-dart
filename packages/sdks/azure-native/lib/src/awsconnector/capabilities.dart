import 'package:pulumi/pulumi.dart' as pulumi;

/// Capabilities enum
enum Capabilities(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cAPABILITYAUTOEXPAND("CAPABILITY_AUTO_EXPAND"),
  cAPABILITYIAM("CAPABILITY_IAM"),
  cAPABILITYNAMEDIAM("CAPABILITY_NAMED_IAM");

  static Capabilities fromValue(String value) => switch (value) {
    "CAPABILITY_AUTO_EXPAND" => .cAPABILITYAUTOEXPAND,
    "CAPABILITY_IAM" => .cAPABILITYIAM,
    "CAPABILITY_NAMED_IAM" => .cAPABILITYNAMEDIAM,
    _ => throw ArgumentError('Unknown Capabilities value: $value'),
  };
}
