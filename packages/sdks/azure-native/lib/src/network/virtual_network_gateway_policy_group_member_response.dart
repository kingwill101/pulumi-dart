// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Vpn Client Connection configuration PolicyGroup member
class const VirtualNetworkGatewayPolicyGroupMemberResponse({
  /// The Vpn Policy member attribute type.
  final pulumi.Input<String?>? attributeType,

  /// The value of Attribute used for this VirtualNetworkGatewayPolicyGroupMember.
  final pulumi.Input<String?>? attributeValue,

  /// Name of the VirtualNetworkGatewayPolicyGroupMember.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeType': ?attributeType,
      'attributeValue': ?attributeValue,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeType: pulumi.decodeOptionalInput(
        map['attributeType'],
        pulumi.decodeString,
      ),
      attributeValue: pulumi.decodeOptionalInput(
        map['attributeValue'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
