import 'package:pulumi/pulumi.dart' as pulumi;

/// How to resolve field value conflicts when migrating a self-managed add-on to an Amazon EKS add-on. Valid values are `NONE` and `OVERWRITE`. For more details see the [CreateAddon](https://docs.aws.amazon.com/eks/latest/APIReference/API_CreateAddon.html) API Docs.
enum ResolveConflictsOnCreate(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("NONE"),
  overwrite("OVERWRITE");

  static ResolveConflictsOnCreate fromValue(String value) => switch (value) {
    "NONE" => .none,
    "OVERWRITE" => .overwrite,
    _ => throw ArgumentError('Unknown ResolveConflictsOnCreate value: $value'),
  };
}
