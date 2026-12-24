// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualMachineWsfcDomainCredential({
  /// The account password used for creating cluster.
  required final pulumi.Input<String> clusterBootstrapAccountPassword,

  /// The account password used for operating cluster.
  required final pulumi.Input<String> clusterOperatorAccountPassword,

  /// The account password under which SQL service will run on all participating SQL virtual machines in the cluster.
  required final pulumi.Input<String> sqlServiceAccountPassword,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterBootstrapAccountPassword': clusterBootstrapAccountPassword,
      'clusterOperatorAccountPassword': clusterOperatorAccountPassword,
      'sqlServiceAccountPassword': sqlServiceAccountPassword,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterBootstrapAccountPassword: pulumi.decodeInput(
        map['clusterBootstrapAccountPassword'],
        pulumi.decodeString,
      ),
      clusterOperatorAccountPassword: pulumi.decodeInput(
        map['clusterOperatorAccountPassword'],
        pulumi.decodeString,
      ),
      sqlServiceAccountPassword: pulumi.decodeInput(
        map['sqlServiceAccountPassword'],
        pulumi.decodeString,
      ),
    );
  }
}
