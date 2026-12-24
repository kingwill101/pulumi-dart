// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_resource_management_private_link_args_doc}
/// The set of arguments for ResourceManagementPrivateLink.
/// {@endtemplate}
/// {@macro pulumi_authorization_resource_management_private_link_args_doc}
class const ResourceManagementPrivateLinkArgs({
  /// the region to create private link association.
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the resource management private link.
  final pulumi.Input<String?>? rmplName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'rmplName': ?rmplName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      rmplName: pulumi.decodeOptionalInput(
        map['rmplName'],
        pulumi.decodeString,
      ),
    );
  }
}
