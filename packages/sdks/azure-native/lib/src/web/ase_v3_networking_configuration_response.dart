// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Full view of networking configuration for an ASE.
class const AseV3NetworkingConfigurationResponse({
  /// Property to enable and disable new private endpoint connection creation on ASE
  final pulumi.Input<bool?>? allowNewPrivateEndpointConnections,
  required final pulumi.Input<List<String>> externalInboundIpAddresses,

  /// Property to enable and disable FTP on ASEV3
  final pulumi.Input<bool?>? ftpEnabled,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  required final pulumi.Input<String> id,

  /// Customer provided Inbound IP Address. Only able to be set on Ase create.
  final pulumi.Input<String?>? inboundIpAddressOverride,
  required final pulumi.Input<List<String>> internalInboundIpAddresses,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,
  required final pulumi.Input<List<String>> linuxOutboundIpAddresses,

  /// The name of the resource
  required final pulumi.Input<String> name,

  /// Property to enable and disable Remote Debug on ASEV3
  final pulumi.Input<bool?>? remoteDebugEnabled,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  required final pulumi.Input<SystemDataResponse> systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  required final pulumi.Input<String> type,
  required final pulumi.Input<List<String>> windowsOutboundIpAddresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowNewPrivateEndpointConnections': ?allowNewPrivateEndpointConnections,
      'externalInboundIpAddresses': externalInboundIpAddresses,
      'ftpEnabled': ?ftpEnabled,
      'id': id,
      'inboundIpAddressOverride': ?inboundIpAddressOverride,
      'internalInboundIpAddresses': internalInboundIpAddresses,
      'kind': ?kind,
      'linuxOutboundIpAddresses': linuxOutboundIpAddresses,
      'name': name,
      'remoteDebugEnabled': ?remoteDebugEnabled,
      'systemData':
          pulumi.Input.mapInputValue<SystemDataResponse, Map<String, dynamic>>(
            systemData,
            (value) => value.toMap(),
          ),
      'type': type,
      'windowsOutboundIpAddresses': windowsOutboundIpAddresses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowNewPrivateEndpointConnections: pulumi.decodeOptionalInput(
        map['allowNewPrivateEndpointConnections'],
        pulumi.decodeBool,
      ),
      externalInboundIpAddresses: pulumi.decodeInput(
        map['externalInboundIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ftpEnabled: pulumi.decodeOptionalInput(
        map['ftpEnabled'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      inboundIpAddressOverride: pulumi.decodeOptionalInput(
        map['inboundIpAddressOverride'],
        pulumi.decodeString,
      ),
      internalInboundIpAddresses: pulumi.decodeInput(
        map['internalInboundIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      linuxOutboundIpAddresses: pulumi.decodeInput(
        map['linuxOutboundIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      remoteDebugEnabled: pulumi.decodeOptionalInput(
        map['remoteDebugEnabled'],
        pulumi.decodeBool,
      ),
      systemData: pulumi.decodeObjectInput(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      windowsOutboundIpAddresses: pulumi.decodeInput(
        map['windowsOutboundIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
