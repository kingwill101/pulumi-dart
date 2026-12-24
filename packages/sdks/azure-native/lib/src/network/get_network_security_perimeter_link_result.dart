// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNetworkSecurityPerimeterLink.
class const GetNetworkSecurityPerimeterLinkResult({
  /// Perimeter ARM Id for the remote NSP with which the link gets created in Auto-approval mode. It should be used when the NSP admin have Microsoft.Network/networkSecurityPerimeters/linkPerimeter/action permission on the remote NSP resource.
  final String? autoApprovedRemotePerimeterResourceId,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A message passed to the owner of the remote NSP link resource with this connection request. In case of Auto-approved flow, it is default to 'Auto Approved'. Restricted to 140 chars.
  final String? description,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// Local Inbound profile names to which Inbound is allowed. Use ['*'] to allow inbound to all profiles.
  final List<String>? localInboundProfiles,

  /// Local Outbound profile names from which Outbound is allowed. In current version, it is readonly property and it's value is set to ['*'] to allow outbound from all profiles. In later version, user will be able to modify it.
  final List<String>? localOutboundProfiles,

  /// Resource name.
  final String? name,

  /// The provisioning state of the NSP Link resource.
  final String? provisioningState,

  /// Remote Inbound profile names to which Inbound is allowed. Use ['*'] to allow inbound to all profiles. This property can only be updated in auto-approval mode.
  final List<String>? remoteInboundProfiles,

  /// Remote Outbound profile names from which Outbound is allowed. In current version, it is readonly property and it's value is set to ['*'] to allow outbound from all profiles. In later version, user will be able to modify it.
  final List<String>? remoteOutboundProfiles,

  /// Remote NSP Guid with which the link gets created.
  final String? remotePerimeterGuid,

  /// Remote NSP location with which the link gets created.
  final String? remotePerimeterLocation,

  /// The NSP link state.
  final String? status,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoApprovedRemotePerimeterResourceId':
          ?autoApprovedRemotePerimeterResourceId,
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'etag': ?etag,
      'id': ?id,
      'localInboundProfiles': ?localInboundProfiles,
      'localOutboundProfiles': ?localOutboundProfiles,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'remoteInboundProfiles': ?remoteInboundProfiles,
      'remoteOutboundProfiles': ?remoteOutboundProfiles,
      'remotePerimeterGuid': ?remotePerimeterGuid,
      'remotePerimeterLocation': ?remotePerimeterLocation,
      'status': ?status,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoApprovedRemotePerimeterResourceId: pulumi.decodeOptional(
        map['autoApprovedRemotePerimeterResourceId'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      localInboundProfiles: pulumi.decodeOptional(
        map['localInboundProfiles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      localOutboundProfiles: pulumi.decodeOptional(
        map['localOutboundProfiles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      remoteInboundProfiles: pulumi.decodeOptional(
        map['remoteInboundProfiles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      remoteOutboundProfiles: pulumi.decodeOptional(
        map['remoteOutboundProfiles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      remotePerimeterGuid: pulumi.decodeOptional(
        map['remotePerimeterGuid'],
        pulumi.decodeString,
      ),
      remotePerimeterLocation: pulumi.decodeOptional(
        map['remotePerimeterLocation'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
