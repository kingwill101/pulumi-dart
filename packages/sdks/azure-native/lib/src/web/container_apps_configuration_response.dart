// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ContainerAppsConfigurationResponse({
  /// Resource ID of a subnet for control plane infrastructure components. This subnet must be in the same VNET as the subnet defined in appSubnetResourceId. Must not overlap with the IP range defined in platformReservedCidr, if defined.
  final pulumi.Input<String?>? appSubnetResourceId,

  /// Resource ID of a subnet for control plane infrastructure components. This subnet must be in the same VNET as the subnet defined in appSubnetResourceId. Must not overlap with the IP range defined in platformReservedCidr, if defined.
  final pulumi.Input<String?>? controlPlaneSubnetResourceId,

  /// Azure Monitor instrumentation key used by Dapr to export Service to Service communication telemetry
  final pulumi.Input<String?>? daprAIInstrumentationKey,

  /// CIDR notation IP range assigned to the Docker bridge network. It must not overlap with any Subnet IP ranges or the IP range defined in platformReservedCidr, if defined.
  final pulumi.Input<String?>? dockerBridgeCidr,

  /// IP range in CIDR notation that can be reserved for environment infrastructure IP addresses. It must not overlap with any other Subnet IP ranges.
  final pulumi.Input<String?>? platformReservedCidr,

  /// An IP address from the IP range defined by platformReservedCidr that will be reserved for the internal DNS server
  final pulumi.Input<String?>? platformReservedDnsIP,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appSubnetResourceId': ?appSubnetResourceId,
      'controlPlaneSubnetResourceId': ?controlPlaneSubnetResourceId,
      'daprAIInstrumentationKey': ?daprAIInstrumentationKey,
      'dockerBridgeCidr': ?dockerBridgeCidr,
      'platformReservedCidr': ?platformReservedCidr,
      'platformReservedDnsIP': ?platformReservedDnsIP,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appSubnetResourceId: pulumi.decodeOptionalInput(
        map['appSubnetResourceId'],
        pulumi.decodeString,
      ),
      controlPlaneSubnetResourceId: pulumi.decodeOptionalInput(
        map['controlPlaneSubnetResourceId'],
        pulumi.decodeString,
      ),
      daprAIInstrumentationKey: pulumi.decodeOptionalInput(
        map['daprAIInstrumentationKey'],
        pulumi.decodeString,
      ),
      dockerBridgeCidr: pulumi.decodeOptionalInput(
        map['dockerBridgeCidr'],
        pulumi.decodeString,
      ),
      platformReservedCidr: pulumi.decodeOptionalInput(
        map['platformReservedCidr'],
        pulumi.decodeString,
      ),
      platformReservedDnsIP: pulumi.decodeOptionalInput(
        map['platformReservedDnsIP'],
        pulumi.decodeString,
      ),
    );
  }
}
