// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The security profile which contains Ssh public key for the HDInsight cluster.
class const SecurityProfileResponse({
  /// The resource ID of the user's Azure Active Directory Domain Service.
  final pulumi.Input<String?>? aaddsResourceId,

  /// Optional. The Distinguished Names for cluster user groups
  final pulumi.Input<List<String>?>? clusterUsersGroupDNs,

  /// The directory type.
  final pulumi.Input<String?>? directoryType,

  /// The organization's active directory domain.
  final pulumi.Input<String?>? domain,

  /// The domain admin password.
  final pulumi.Input<String?>? domainUserPassword,

  /// The domain user account that will have admin privileges on the cluster.
  final pulumi.Input<String?>? domainUsername,

  /// The LDAPS protocol URLs to communicate with the Active Directory.
  final pulumi.Input<List<String>?>? ldapsUrls,

  /// User assigned identity that has permissions to read and create cluster-related artifacts in the user's AADDS.
  final pulumi.Input<String?>? msiResourceId,

  /// The organizational unit within the Active Directory to place the cluster and service accounts.
  final pulumi.Input<String?>? organizationalUnitDN,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aaddsResourceId': ?aaddsResourceId,
      'clusterUsersGroupDNs': ?clusterUsersGroupDNs,
      'directoryType': ?directoryType,
      'domain': ?domain,
      'domainUserPassword': ?domainUserPassword,
      'domainUsername': ?domainUsername,
      'ldapsUrls': ?ldapsUrls,
      'msiResourceId': ?msiResourceId,
      'organizationalUnitDN': ?organizationalUnitDN,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aaddsResourceId: pulumi.decodeOptionalInput(
        map['aaddsResourceId'],
        pulumi.decodeString,
      ),
      clusterUsersGroupDNs: pulumi.decodeOptionalInput(
        map['clusterUsersGroupDNs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      directoryType: pulumi.decodeOptionalInput(
        map['directoryType'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      domainUserPassword: pulumi.decodeOptionalInput(
        map['domainUserPassword'],
        pulumi.decodeString,
      ),
      domainUsername: pulumi.decodeOptionalInput(
        map['domainUsername'],
        pulumi.decodeString,
      ),
      ldapsUrls: pulumi.decodeOptionalInput(
        map['ldapsUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      msiResourceId: pulumi.decodeOptionalInput(
        map['msiResourceId'],
        pulumi.decodeString,
      ),
      organizationalUnitDN: pulumi.decodeOptionalInput(
        map['organizationalUnitDN'],
        pulumi.decodeString,
      ),
    );
  }
}
