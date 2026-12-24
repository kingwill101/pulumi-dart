// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InteractiveQueryClusterSecurityProfile({
  /// The resource ID of the Azure Active Directory Domain Service. Changing this forces a new resource to be created.
  required final pulumi.Input<String> aaddsResourceId,

  /// A list of the distinguished names for the cluster user groups. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? clusterUsersGroupDns,

  /// The name of the Azure Active Directory Domain. Changing this forces a new resource to be created.
  required final pulumi.Input<String> domainName,

  /// The user password of the Azure Active Directory Domain. Changing this forces a new resource to be created.
  required final pulumi.Input<String> domainUserPassword,

  /// The username of the Azure Active Directory Domain. Changing this forces a new resource to be created.
  required final pulumi.Input<String> domainUsername,

  /// A list of the LDAPS URLs to communicate with the Azure Active Directory. Changing this forces a new resource to be created.
  required final pulumi.Input<List<String>> ldapsUrls,

  /// The User Assigned Identity for the HDInsight Cluster. Changing this forces a new resource to be created.
  required final pulumi.Input<String> msiResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aaddsResourceId': aaddsResourceId,
      'clusterUsersGroupDns': ?clusterUsersGroupDns,
      'domainName': domainName,
      'domainUserPassword': domainUserPassword,
      'domainUsername': domainUsername,
      'ldapsUrls': ldapsUrls,
      'msiResourceId': msiResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aaddsResourceId: pulumi.decodeInput(
        map['aaddsResourceId'],
        pulumi.decodeString,
      ),
      clusterUsersGroupDns: pulumi.decodeOptionalInput(
        map['clusterUsersGroupDns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      domainUserPassword: pulumi.decodeInput(
        map['domainUserPassword'],
        pulumi.decodeString,
      ),
      domainUsername: pulumi.decodeInput(
        map['domainUsername'],
        pulumi.decodeString,
      ),
      ldapsUrls: pulumi.decodeInput(
        map['ldapsUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      msiResourceId: pulumi.decodeInput(
        map['msiResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
