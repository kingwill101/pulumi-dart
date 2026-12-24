// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Full view of networking configuration for an ASE.
class const AseV3NetworkingConfiguration({
  /// Property to enable and disable new private endpoint connection creation on ASE
  final pulumi.Input<bool?>? allowNewPrivateEndpointConnections,

  /// Property to enable and disable FTP on ASEV3
  final pulumi.Input<bool?>? ftpEnabled,

  /// Customer provided Inbound IP Address. Only able to be set on Ase create.
  final pulumi.Input<String?>? inboundIpAddressOverride,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// Property to enable and disable Remote Debug on ASEV3
  final pulumi.Input<bool?>? remoteDebugEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowNewPrivateEndpointConnections': ?allowNewPrivateEndpointConnections,
      'ftpEnabled': ?ftpEnabled,
      'inboundIpAddressOverride': ?inboundIpAddressOverride,
      'kind': ?kind,
      'remoteDebugEnabled': ?remoteDebugEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowNewPrivateEndpointConnections: pulumi.decodeOptionalInput(
        map['allowNewPrivateEndpointConnections'],
        pulumi.decodeBool,
      ),
      ftpEnabled: pulumi.decodeOptionalInput(
        map['ftpEnabled'],
        pulumi.decodeBool,
      ),
      inboundIpAddressOverride: pulumi.decodeOptionalInput(
        map['inboundIpAddressOverride'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      remoteDebugEnabled: pulumi.decodeOptionalInput(
        map['remoteDebugEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
