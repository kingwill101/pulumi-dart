// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CoreNetworkConnectorConfigurationVpcEgressConfiguration({
  /// Compute resource types that may use this connector. Valid values: `MicroVm`.
  required final pulumi.Input<List<String>> associatedComputeResourceTypes,

  /// Network protocol. Valid values: `IPv4`, `DualStack`.
  final pulumi.Input<String?>? networkProtocol,

  /// Set of security group IDs applied to the connector's ENIs.
  required final pulumi.Input<List<String>> securityGroupIds,

  /// Set of subnet IDs where the connector provisions its ENIs.
  required final pulumi.Input<List<String>> subnetIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedComputeResourceTypes': associatedComputeResourceTypes,
      'networkProtocol': ?networkProtocol,
      'securityGroupIds': securityGroupIds,
      'subnetIds': subnetIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedComputeResourceTypes: pulumi.decodeInput(
        map['associatedComputeResourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      networkProtocol: pulumi.decodeOptionalInput(
        map['networkProtocol'],
        pulumi.decodeString,
      ),
      securityGroupIds: pulumi.decodeInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetIds: pulumi.decodeInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
