import 'package:pulumi/pulumi.dart' as pulumi;

/// The source type that will trigger the notification
enum SourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  alert("Alert"),
  attackPath("AttackPath");

  static SourceType fromValue(String value) => switch (value) {
    "Alert" => .alert,
    "AttackPath" => .attackPath,
    _ => throw ArgumentError('Unknown SourceType value: $value'),
  };
}
