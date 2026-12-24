import 'package:pulumi/pulumi.dart' as pulumi;

/// The scope of dynamic vnet assignment.
enum DynamicVNetAssignmentScope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("none"),
  job("job");

  static DynamicVNetAssignmentScope fromValue(String value) => switch (value) {
    "none" => .none,
    "job" => .job,
    _ => throw ArgumentError(
      'Unknown DynamicVNetAssignmentScope value: $value',
    ),
  };
}
