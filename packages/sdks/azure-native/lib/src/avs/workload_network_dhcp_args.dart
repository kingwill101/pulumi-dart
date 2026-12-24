import 'package:pulumi/pulumi.dart' as pulumi;

import 'workload_network_dhcp_relay.dart';
import 'workload_network_dhcp_server.dart';

/// {@template pulumi_avs_workload_network_dhcp_args_doc}
/// The set of arguments for WorkloadNetworkDhcp.
/// {@endtemplate}
/// {@macro pulumi_avs_workload_network_dhcp_args_doc}
class const WorkloadNetworkDhcpArgs({
  /// The ID of the DHCP configuration
  final pulumi.Input<String?>? dhcpId,

  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  /// Typed view of [properties].
  pulumi.Output<WorkloadNetworkDhcpArgsPropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<WorkloadNetworkDhcpArgsPropertiesUnion?>(
            input,
            (value) => value == null
                ? null
                : WorkloadNetworkDhcpArgsPropertiesUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dhcpId': ?dhcpId,
      'privateCloudName': privateCloudName,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dhcpId: pulumi.decodeOptionalInput(map['dhcpId'], pulumi.decodeString),
      privateCloudName: pulumi.decodeInput(
        map['privateCloudName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'dhcpType' wire property.
sealed class WorkloadNetworkDhcpArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    WorkloadNetworkDhcpArgsPropertiesUnion item => item,
    WorkloadNetworkDhcpRelay item =>
      WorkloadNetworkDhcpArgsPropertiesUnionAsWorkloadNetworkDhcpRelay(item),
    WorkloadNetworkDhcpServer item =>
      WorkloadNetworkDhcpArgsPropertiesUnionAsWorkloadNetworkDhcpServer(item),
    Map map => pulumi.decodeObject(
      map,
      WorkloadNetworkDhcpArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid WorkloadNetworkDhcpArgsPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['dhcpType']) {
    'RELAY' => WorkloadNetworkDhcpArgsPropertiesUnionAsWorkloadNetworkDhcpRelay(
      WorkloadNetworkDhcpRelay.fromMap(map),
    ),
    'SERVER' =>
      WorkloadNetworkDhcpArgsPropertiesUnionAsWorkloadNetworkDhcpServer(
        WorkloadNetworkDhcpServer.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown WorkloadNetworkDhcpArgsPropertiesUnion discriminator',
    ),
  };
}

final class const WorkloadNetworkDhcpArgsPropertiesUnionAsWorkloadNetworkDhcpRelay(
  final WorkloadNetworkDhcpRelay value,
) extends WorkloadNetworkDhcpArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'dhcpType': 'RELAY', ...value.toMap()};
}

final class const WorkloadNetworkDhcpArgsPropertiesUnionAsWorkloadNetworkDhcpServer(
  final WorkloadNetworkDhcpServer value,
) extends WorkloadNetworkDhcpArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'dhcpType': 'SERVER', ...value.toMap()};
}
