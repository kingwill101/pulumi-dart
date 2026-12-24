// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Active Directory account details to operate Windows Server Failover Cluster.
class const WsfcDomainProfile({
  /// Account name used for creating cluster (at minimum needs permissions to 'Create Computer Objects' in domain).
  final pulumi.Input<String?>? clusterBootstrapAccount,

  /// Account name used for operating cluster i.e. will be part of administrators group on all the participating virtual machines in the cluster.
  final pulumi.Input<String?>? clusterOperatorAccount,

  /// Cluster subnet type.
  final pulumi.Input<dynamic>? clusterSubnetType,

  /// Fully qualified name of the domain.
  final pulumi.Input<String?>? domainFqdn,

  /// Optional path for fileshare witness.
  final pulumi.Input<String?>? fileShareWitnessPath,

  /// The flag to check if SQL service account is GMSA.
  final pulumi.Input<bool?>? isSqlServiceAccountGmsa,

  /// Organizational Unit path in which the nodes and cluster will be present.
  final pulumi.Input<String?>? ouPath,

  /// Account name under which SQL service will run on all participating SQL virtual machines in the cluster.
  final pulumi.Input<String?>? sqlServiceAccount,

  /// Primary key of the witness storage account.
  final pulumi.Input<String?>? storageAccountPrimaryKey,

  /// Fully qualified ARM resource id of the witness storage account.
  final pulumi.Input<String?>? storageAccountUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterBootstrapAccount': ?clusterBootstrapAccount,
      'clusterOperatorAccount': ?clusterOperatorAccount,
      'clusterSubnetType': ?clusterSubnetType,
      'domainFqdn': ?domainFqdn,
      'fileShareWitnessPath': ?fileShareWitnessPath,
      'isSqlServiceAccountGmsa': ?isSqlServiceAccountGmsa,
      'ouPath': ?ouPath,
      'sqlServiceAccount': ?sqlServiceAccount,
      'storageAccountPrimaryKey': ?storageAccountPrimaryKey,
      'storageAccountUrl': ?storageAccountUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterBootstrapAccount: pulumi.decodeOptionalInput(
        map['clusterBootstrapAccount'],
        pulumi.decodeString,
      ),
      clusterOperatorAccount: pulumi.decodeOptionalInput(
        map['clusterOperatorAccount'],
        pulumi.decodeString,
      ),
      clusterSubnetType: pulumi.decodeOptionalInput(
        map['clusterSubnetType'],
        (value) => value,
      ),
      domainFqdn: pulumi.decodeOptionalInput(
        map['domainFqdn'],
        pulumi.decodeString,
      ),
      fileShareWitnessPath: pulumi.decodeOptionalInput(
        map['fileShareWitnessPath'],
        pulumi.decodeString,
      ),
      isSqlServiceAccountGmsa: pulumi.decodeOptionalInput(
        map['isSqlServiceAccountGmsa'],
        pulumi.decodeBool,
      ),
      ouPath: pulumi.decodeOptionalInput(map['ouPath'], pulumi.decodeString),
      sqlServiceAccount: pulumi.decodeOptionalInput(
        map['sqlServiceAccount'],
        pulumi.decodeString,
      ),
      storageAccountPrimaryKey: pulumi.decodeOptionalInput(
        map['storageAccountPrimaryKey'],
        pulumi.decodeString,
      ),
      storageAccountUrl: pulumi.decodeOptionalInput(
        map['storageAccountUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
