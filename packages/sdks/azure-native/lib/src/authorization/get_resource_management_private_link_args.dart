// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_get_resource_management_private_link_args_doc}
/// Arguments for getResourceManagementPrivateLink.
/// {@endtemplate}
/// {@macro pulumi_authorization_get_resource_management_private_link_args_doc}
class const GetResourceManagementPrivateLinkArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the resource management private link.
  required final pulumi.Input<String> rmplName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'rmplName': rmplName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      rmplName: pulumi.decodeInput(map['rmplName'], pulumi.decodeString),
    );
  }
}
