import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';
import 'workload_network_dhcp_relay_response.dart';
import 'workload_network_dhcp_server_response.dart';

/// Result data returned by getWorkloadNetworkDhcp.
class const GetWorkloadNetworkDhcpResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// The resource-specific properties for this resource.
  final dynamic properties,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [properties].
  GetWorkloadNetworkDhcpResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetWorkloadNetworkDhcpResultPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'properties': ?properties,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'dhcpType' wire property.
sealed class GetWorkloadNetworkDhcpResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetWorkloadNetworkDhcpResultPropertiesUnion item => item,
    WorkloadNetworkDhcpRelayResponse item =>
      GetWorkloadNetworkDhcpResultPropertiesUnionAsWorkloadNetworkDhcpRelayResponse(
        item,
      ),
    WorkloadNetworkDhcpServerResponse item =>
      GetWorkloadNetworkDhcpResultPropertiesUnionAsWorkloadNetworkDhcpServerResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetWorkloadNetworkDhcpResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetWorkloadNetworkDhcpResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['dhcpType']) {
    'RELAY' =>
      GetWorkloadNetworkDhcpResultPropertiesUnionAsWorkloadNetworkDhcpRelayResponse(
        WorkloadNetworkDhcpRelayResponse.fromMap(map),
      ),
    'SERVER' =>
      GetWorkloadNetworkDhcpResultPropertiesUnionAsWorkloadNetworkDhcpServerResponse(
        WorkloadNetworkDhcpServerResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetWorkloadNetworkDhcpResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetWorkloadNetworkDhcpResultPropertiesUnionAsWorkloadNetworkDhcpRelayResponse(
  final WorkloadNetworkDhcpRelayResponse value,
) extends GetWorkloadNetworkDhcpResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'dhcpType': 'RELAY', ...value.toMap()};
}

final class const GetWorkloadNetworkDhcpResultPropertiesUnionAsWorkloadNetworkDhcpServerResponse(
  final WorkloadNetworkDhcpServerResponse value,
) extends GetWorkloadNetworkDhcpResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'dhcpType': 'SERVER', ...value.toMap()};
}
