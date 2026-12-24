// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devcenter_network_connection_args_doc}
/// The set of arguments for NetworkConnection.
/// {@endtemplate}
/// {@macro pulumi_devcenter_network_connection_args_doc}
class const NetworkConnectionArgs({
  /// AAD Join type.
  required final pulumi.Input<dynamic> domainJoinType,

  /// Active Directory domain name
  final pulumi.Input<String?>? domainName,

  /// The password for the account used to join domain
  final pulumi.Input<String?>? domainPassword,

  /// The username of an Active Directory account (user or service account) that has permissions to create computer objects in Active Directory. Required format: admin@contoso.com.
  final pulumi.Input<String?>? domainUsername,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Name of the Network Connection that can be applied to a Pool.
  final pulumi.Input<String?>? networkConnectionName,

  /// The name for resource group where NICs will be placed.
  final pulumi.Input<String?>? networkingResourceGroupName,

  /// Active Directory domain Organization Unit (OU)
  final pulumi.Input<String?>? organizationUnit,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The subnet to attach Virtual Machines to
  required final pulumi.Input<String> subnetId,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainJoinType': domainJoinType,
      'domainName': ?domainName,
      'domainPassword': ?domainPassword,
      'domainUsername': ?domainUsername,
      'location': ?location,
      'networkConnectionName': ?networkConnectionName,
      'networkingResourceGroupName': ?networkingResourceGroupName,
      'organizationUnit': ?organizationUnit,
      'resourceGroupName': resourceGroupName,
      'subnetId': subnetId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainJoinType: pulumi.decodeInput(
        map['domainJoinType'],
        (value) => value,
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      domainPassword: pulumi.decodeOptionalInput(
        map['domainPassword'],
        pulumi.decodeString,
      ),
      domainUsername: pulumi.decodeOptionalInput(
        map['domainUsername'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkConnectionName: pulumi.decodeOptionalInput(
        map['networkConnectionName'],
        pulumi.decodeString,
      ),
      networkingResourceGroupName: pulumi.decodeOptionalInput(
        map['networkingResourceGroupName'],
        pulumi.decodeString,
      ),
      organizationUnit: pulumi.decodeOptionalInput(
        map['organizationUnit'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
