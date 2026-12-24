import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The infrastructure type this Membership is running on.
enum MembershipInfrastructureTypeGkehubV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  infrastructureTypeUnspecified("INFRASTRUCTURE_TYPE_UNSPECIFIED"),
  onPrem("ON_PREM"),
  multiCloud("MULTI_CLOUD");

  static MembershipInfrastructureTypeGkehubV1beta1 fromValue(String value) =>
      switch (value) {
        "INFRASTRUCTURE_TYPE_UNSPECIFIED" => .infrastructureTypeUnspecified,
        "ON_PREM" => .onPrem,
        "MULTI_CLOUD" => .multiCloud,
        _ => throw ArgumentError(
          'Unknown MembershipInfrastructureTypeGkehubV1beta1 value: $value',
        ),
      };
}
