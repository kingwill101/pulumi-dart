// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_network_security_perimeter_link_args_doc}
/// The set of arguments for NetworkSecurityPerimeterLink.
/// {@endtemplate}
/// {@macro pulumi_network_network_security_perimeter_link_args_doc}
class const NetworkSecurityPerimeterLinkArgs({
  /// Perimeter ARM Id for the remote NSP with which the link gets created in Auto-approval mode. It should be used when the NSP admin have Microsoft.Network/networkSecurityPerimeters/linkPerimeter/action permission on the remote NSP resource.
  final pulumi.Input<String?>? autoApprovedRemotePerimeterResourceId,

  /// A message passed to the owner of the remote NSP link resource with this connection request. In case of Auto-approved flow, it is default to 'Auto Approved'. Restricted to 140 chars.
  final pulumi.Input<String?>? description,

  /// The name of the NSP link.
  final pulumi.Input<String?>? linkName,

  /// Local Inbound profile names to which Inbound is allowed. Use ['*'] to allow inbound to all profiles.
  final pulumi.Input<List<String>?>? localInboundProfiles,

  /// The name of the network security perimeter.
  required final pulumi.Input<String> networkSecurityPerimeterName,

  /// Remote Inbound profile names to which Inbound is allowed. Use ['*'] to allow inbound to all profiles. This property can only be updated in auto-approval mode.
  final pulumi.Input<List<String>?>? remoteInboundProfiles,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoApprovedRemotePerimeterResourceId':
          ?autoApprovedRemotePerimeterResourceId,
      'description': ?description,
      'linkName': ?linkName,
      'localInboundProfiles': ?localInboundProfiles,
      'networkSecurityPerimeterName': networkSecurityPerimeterName,
      'remoteInboundProfiles': ?remoteInboundProfiles,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoApprovedRemotePerimeterResourceId: pulumi.decodeOptionalInput(
        map['autoApprovedRemotePerimeterResourceId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      linkName: pulumi.decodeOptionalInput(
        map['linkName'],
        pulumi.decodeString,
      ),
      localInboundProfiles: pulumi.decodeOptionalInput(
        map['localInboundProfiles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      networkSecurityPerimeterName: pulumi.decodeInput(
        map['networkSecurityPerimeterName'],
        pulumi.decodeString,
      ),
      remoteInboundProfiles: pulumi.decodeOptionalInput(
        map['remoteInboundProfiles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
