import 'package:pulumi/pulumi.dart' as pulumi;

/// The resource access policy.
enum ResourceAccessPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueAcisReadAllowed("AcisReadAllowed"),
  valueAcisActionAllowed("AcisActionAllowed");

  static ResourceAccessPolicy fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "AcisReadAllowed" => .valueAcisReadAllowed,
    "AcisActionAllowed" => .valueAcisActionAllowed,
    _ => throw ArgumentError('Unknown ResourceAccessPolicy value: $value'),
  };
}
