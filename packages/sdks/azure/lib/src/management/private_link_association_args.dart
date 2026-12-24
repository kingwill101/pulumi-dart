// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_management_private_link_association_private_link_association_args_doc}
/// The set of arguments for PrivateLinkAssociation.
/// {@endtemplate}
/// {@macro pulumi_management_private_link_association_private_link_association_args_doc}
class const PrivateLinkAssociationArgs({
  /// Specifies the Management Group ID within which this Private Link Association should exist. Changing this forces a new Private Link Association to be created.
  ///
  /// &gt; **Note:** For now, `managementGroupId` must be the ID of [Root Management Group](https://learn.microsoft.com/en-us/azure/governance/management-groups/overview#root-management-group-for-each-directory).
  required final pulumi.Input<String> managementGroupId,

  /// Specifies the name of this Private Link Association, which should be a UUID. If `name` is not provided, a UUID will be generated, you should use the `ignoreChanges` attribute to ignore changes to this field. Changing this forces a new Private Link Association to be created.
  final pulumi.Input<String?>? name,

  /// Whether public network access is allowed. Changing this forces a new Private Link Association to be created.
  required final pulumi.Input<bool> publicNetworkAccessEnabled,

  /// The Resource ID of Resource Management Private Link. Changing this forces a new Private Link Association to be created.
  required final pulumi.Input<String> resourceManagementPrivateLinkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managementGroupId': managementGroupId,
      'name': ?name,
      'publicNetworkAccessEnabled': publicNetworkAccessEnabled,
      'resourceManagementPrivateLinkId': resourceManagementPrivateLinkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managementGroupId: pulumi.decodeInput(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publicNetworkAccessEnabled: pulumi.decodeInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      resourceManagementPrivateLinkId: pulumi.decodeInput(
        map['resourceManagementPrivateLinkId'],
        pulumi.decodeString,
      ),
    );
  }
}
