// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNetworkConnection.
class const GetNetworkConnectionResult({
  /// The Azure Active Directory Join type.
  final String? domainJoinType,

  /// The name of the Azure Active Directory domain.
  final String? domainName,

  /// The username of the Azure Active Directory account (user or service account) that has permissions to create computer objects in Active Directory.
  final String? domainUsername,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region where the Dev Center Network Connection exists.
  final String? location,
  final String? name,

  /// The Azure Active Directory domain Organization Unit (OU).
  final String? organizationUnit,
  final String? resourceGroupName,

  /// The ID of the Subnet that is used to attach Virtual Machines.
  final String? subnetId,

  /// A mapping of tags assigned to the Dev Center Network Connection.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainJoinType': ?domainJoinType,
      'domainName': ?domainName,
      'domainUsername': ?domainUsername,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'organizationUnit': ?organizationUnit,
      'resourceGroupName': ?resourceGroupName,
      'subnetId': ?subnetId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainJoinType: pulumi.decodeOptional(
        map['domainJoinType'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptional(map['domainName'], pulumi.decodeString),
      domainUsername: pulumi.decodeOptional(
        map['domainUsername'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      organizationUnit: pulumi.decodeOptional(
        map['organizationUnit'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptional(map['subnetId'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
