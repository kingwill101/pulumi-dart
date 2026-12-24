import 'package:pulumi/pulumi.dart' as pulumi;

/// The default Object Lock retention mode you want to apply to new objects placed in the specified bucket. If Object Lock is turned on, you must specify ``Mode`` and specify either ``Days`` or ``Years``.
enum DefaultRetentionMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cOMPLIANCE("COMPLIANCE"),
  gOVERNANCE("GOVERNANCE");

  static DefaultRetentionMode fromValue(String value) => switch (value) {
    "COMPLIANCE" => .cOMPLIANCE,
    "GOVERNANCE" => .gOVERNANCE,
    _ => throw ArgumentError('Unknown DefaultRetentionMode value: $value'),
  };
}
