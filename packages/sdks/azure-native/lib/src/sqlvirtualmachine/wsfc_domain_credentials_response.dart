// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Domain credentials for setting up Windows Server Failover Cluster for SQL availability group.
class const WsfcDomainCredentialsResponse({
  /// Cluster bootstrap account password.
  final pulumi.Input<String?>? clusterBootstrapAccountPassword,

  /// Cluster operator account password.
  final pulumi.Input<String?>? clusterOperatorAccountPassword,

  /// SQL service account password.
  final pulumi.Input<String?>? sqlServiceAccountPassword,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterBootstrapAccountPassword': ?clusterBootstrapAccountPassword,
      'clusterOperatorAccountPassword': ?clusterOperatorAccountPassword,
      'sqlServiceAccountPassword': ?sqlServiceAccountPassword,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterBootstrapAccountPassword: pulumi.decodeOptionalInput(
        map['clusterBootstrapAccountPassword'],
        pulumi.decodeString,
      ),
      clusterOperatorAccountPassword: pulumi.decodeOptionalInput(
        map['clusterOperatorAccountPassword'],
        pulumi.decodeString,
      ),
      sqlServiceAccountPassword: pulumi.decodeOptionalInput(
        map['sqlServiceAccountPassword'],
        pulumi.decodeString,
      ),
    );
  }
}
