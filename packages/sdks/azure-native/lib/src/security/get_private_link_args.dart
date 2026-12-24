// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_security_get_private_link_args_doc}
/// Arguments for getPrivateLink.
/// {@endtemplate}
/// {@macro pulumi_security_get_private_link_args_doc}
class const GetPrivateLinkArgs({
  /// The name of the private link resource. Must be unique within the resource group and follow Azure naming conventions.
  required final pulumi.Input<String> privateLinkName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateLinkName': privateLinkName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateLinkName: pulumi.decodeInput(
        map['privateLinkName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
