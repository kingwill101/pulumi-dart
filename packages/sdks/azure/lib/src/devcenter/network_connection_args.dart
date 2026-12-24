// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devcenter_network_connection_network_connection_args_doc}
/// The set of arguments for NetworkConnection.
/// {@endtemplate}
/// {@macro pulumi_devcenter_network_connection_network_connection_args_doc}
class const NetworkConnectionArgs({
  /// The Azure Active Directory Join type. Possible values are `AzureADJoin`, `HybridAzureADJoin` and `None`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> domainJoinType,

  /// The name of the Azure Active Directory domain.
  final pulumi.Input<String?>? domainName,

  /// The password for the account used to join domain.
  final pulumi.Input<String?>? domainPassword,

  /// The username of the Azure Active Directory account (user or service account) that has permissions to create computer objects in Active Directory.
  final pulumi.Input<String?>? domainUsername,

  /// The Azure Region where the Dev Center Network Connection should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of this Dev Center Network Connection. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The Azure Active Directory domain Organization Unit (OU).
  final pulumi.Input<String?>? organizationUnit,

  /// Specifies the name of the Resource Group within which this Dev Center Network Connection should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The ID of the Subnet that is used to attach Virtual Machines.
  required final pulumi.Input<String> subnetId,

  /// A mapping of tags which should be assigned to the Dev Center Network Connection.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainJoinType': domainJoinType,
      'domainName': ?domainName,
      'domainPassword': ?domainPassword,
      'domainUsername': ?domainUsername,
      'location': ?location,
      'name': ?name,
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
        pulumi.decodeString,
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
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
