import 'package:pulumi/pulumi.dart' as pulumi;

/// The indicator of whether the platform default endpoints are allowed for the egress traffic.
enum CloudServicesNetworkEnableDefaultEgressEndpoints(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  valueTrue("True"),
  valueFalse("False");

  static CloudServicesNetworkEnableDefaultEgressEndpoints fromValue(
    String value,
  ) => switch (value) {
    "True" => .valueTrue,
    "False" => .valueFalse,
    _ => throw ArgumentError(
      'Unknown CloudServicesNetworkEnableDefaultEgressEndpoints value: $value',
    ),
  };
}
