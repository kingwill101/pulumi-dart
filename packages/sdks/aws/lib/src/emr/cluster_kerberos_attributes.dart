// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterKerberosAttributes({
  /// Active Directory password for `adDomainJoinUser`. This provider cannot perform drift detection of this configuration.
  final pulumi.Input<String?>? adDomainJoinPassword,

  /// Required only when establishing a cross-realm trust with an Active Directory domain. A user with sufficient privileges to join resources to the domain. This provider cannot perform drift detection of this configuration.
  final pulumi.Input<String?>? adDomainJoinUser,

  /// Required only when establishing a cross-realm trust with a KDC in a different realm. The cross-realm principal password, which must be identical across realms. This provider cannot perform drift detection of this configuration.
  final pulumi.Input<String?>? crossRealmTrustPrincipalPassword,

  /// Password used within the cluster for the kadmin service on the cluster-dedicated KDC, which maintains Kerberos principals, password policies, and keytabs for the cluster. This provider cannot perform drift detection of this configuration.
  required final pulumi.Input<String> kdcAdminPassword,

  /// Name of the Kerberos realm to which all nodes in a cluster belong. For example, `EC2.INTERNAL`
  required final pulumi.Input<String> realm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adDomainJoinPassword': ?adDomainJoinPassword,
      'adDomainJoinUser': ?adDomainJoinUser,
      'crossRealmTrustPrincipalPassword': ?crossRealmTrustPrincipalPassword,
      'kdcAdminPassword': kdcAdminPassword,
      'realm': realm,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adDomainJoinPassword: pulumi.decodeOptionalInput(
        map['adDomainJoinPassword'],
        pulumi.decodeString,
      ),
      adDomainJoinUser: pulumi.decodeOptionalInput(
        map['adDomainJoinUser'],
        pulumi.decodeString,
      ),
      crossRealmTrustPrincipalPassword: pulumi.decodeOptionalInput(
        map['crossRealmTrustPrincipalPassword'],
        pulumi.decodeString,
      ),
      kdcAdminPassword: pulumi.decodeInput(
        map['kdcAdminPassword'],
        pulumi.decodeString,
      ),
      realm: pulumi.decodeInput(map['realm'], pulumi.decodeString),
    );
  }
}
