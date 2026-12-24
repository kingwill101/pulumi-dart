import 'package:pulumi/pulumi.dart' as pulumi;

enum ManagedPERequirement(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  required("Required"),
  notRequired("NotRequired"),
  notApplicable("NotApplicable");

  static ManagedPERequirement fromValue(String value) => switch (value) {
    "Required" => .required,
    "NotRequired" => .notRequired,
    "NotApplicable" => .notApplicable,
    _ => throw ArgumentError('Unknown ManagedPERequirement value: $value'),
  };
}
