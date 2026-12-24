import 'package:pulumi/pulumi.dart' as pulumi;

enum LifecycleTagStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  any("any"),
  untagged("untagged"),
  tagged("tagged");

  static LifecycleTagStatus fromValue(String value) => switch (value) {
    "any" => .any,
    "untagged" => .untagged,
    "tagged" => .tagged,
    _ => throw ArgumentError('Unknown LifecycleTagStatus value: $value'),
  };
}
