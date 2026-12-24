import 'package:pulumi/pulumi.dart' as pulumi;

/// Method used to make Relay available
enum AdvancedDatapathObservabilityConfigRelayModeContainerV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  relayModeUnspecified("RELAY_MODE_UNSPECIFIED"),
  disabled("DISABLED"),
  internalVpcLb("INTERNAL_VPC_LB"),
  externalLb("EXTERNAL_LB");

  static AdvancedDatapathObservabilityConfigRelayModeContainerV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "RELAY_MODE_UNSPECIFIED" => .relayModeUnspecified,
    "DISABLED" => .disabled,
    "INTERNAL_VPC_LB" => .internalVpcLb,
    "EXTERNAL_LB" => .externalLb,
    _ => throw ArgumentError(
      'Unknown AdvancedDatapathObservabilityConfigRelayModeContainerV1beta1 value: $value',
    ),
  };
}
