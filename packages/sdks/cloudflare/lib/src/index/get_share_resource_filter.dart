// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetShareResourceFilter({
  /// Filter share resources by resource_type.
  /// Available values: "custom-ruleset", "gateway-policy", "gateway-destination-ip", "gateway-block-page-settings", "gateway-extended-email-matching", "idp-federation-grant", "trust-grant".
  final pulumi.Input<String?>? resourceType,

  /// Filter share resources by status.
  /// Available values: "active", "deleting", "deleted".
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceType': ?resourceType, 'status': ?status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
