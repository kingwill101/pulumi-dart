import 'package:pulumi/pulumi.dart' as pulumi;

/// Logic to apply to the filtering conditions. You can specify that, in order to satisfy the filter, a log must match all conditions or must match at least one condition.
enum FilterRequirement(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  mEETSALL("MEETS_ALL"),
  mEETSANY("MEETS_ANY");

  static FilterRequirement fromValue(String value) => switch (value) {
    "MEETS_ALL" => .mEETSALL,
    "MEETS_ANY" => .mEETSANY,
    _ => throw ArgumentError('Unknown FilterRequirement value: $value'),
  };
}
