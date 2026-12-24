import 'package:pulumi/pulumi.dart' as pulumi;

/// How to resolve field value conflicts for an Amazon EKS add-on if you've changed a value from the Amazon EKS default value. Valid values are `NONE`, `OVERWRITE`, and `PRESERVE`. For more details see the [UpdateAddon](https://docs.aws.amazon.com/eks/latest/APIReference/API_UpdateAddon.html) API Docs.
enum ResolveConflictsOnUpdate(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("NONE"),
  overwrite("OVERWRITE"),
  preserve("PRESERVE");

  static ResolveConflictsOnUpdate fromValue(String value) => switch (value) {
    "NONE" => .none,
    "OVERWRITE" => .overwrite,
    "PRESERVE" => .preserve,
    _ => throw ArgumentError('Unknown ResolveConflictsOnUpdate value: $value'),
  };
}
