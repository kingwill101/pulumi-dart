import 'package:pulumi/pulumi.dart' as pulumi;

/// The tag status of the image.
enum LifecyclePolicyTagStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  tagged("tagged"),
  untagged("untagged"),
  any("any");

  static LifecyclePolicyTagStatus fromValue(String value) => switch (value) {
    "tagged" => .tagged,
    "untagged" => .untagged,
    "any" => .any,
    _ => throw ArgumentError('Unknown LifecyclePolicyTagStatus value: $value'),
  };
}
