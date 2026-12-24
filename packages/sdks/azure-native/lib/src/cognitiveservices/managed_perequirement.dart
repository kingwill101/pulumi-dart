import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies how private endpoints are used with this connection: 'Required', 'NotRequired', or 'NotApplicable'.
enum ManagedPERequirement(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRequired("Required"),
  valueNotRequired("NotRequired"),
  valueNotApplicable("NotApplicable");

  static ManagedPERequirement fromValue(String value) => switch (value) {
    "Required" => .valueRequired,
    "NotRequired" => .valueNotRequired,
    "NotApplicable" => .valueNotApplicable,
    _ => throw ArgumentError('Unknown ManagedPERequirement value: $value'),
  };
}
