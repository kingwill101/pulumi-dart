// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Network related properties of a server
class const NetworkResponse({
  /// Delegated subnet resource id used to setup vnet for a server.
  final pulumi.Input<String?>? delegatedSubnetResourceId,

  /// Private DNS zone resource id.
  final pulumi.Input<String?>? privateDnsZoneResourceId,

  /// Whether or not public network access is allowed for this server. Value is 'Disabled' when server has VNet integration.
  final pulumi.Input<String?>? publicNetworkAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delegatedSubnetResourceId': ?delegatedSubnetResourceId,
      'privateDnsZoneResourceId': ?privateDnsZoneResourceId,
      'publicNetworkAccess': ?publicNetworkAccess,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delegatedSubnetResourceId: pulumi.decodeOptionalInput(
        map['delegatedSubnetResourceId'],
        pulumi.decodeString,
      ),
      privateDnsZoneResourceId: pulumi.decodeOptionalInput(
        map['privateDnsZoneResourceId'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
    );
  }
}
