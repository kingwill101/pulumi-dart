// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_oracle_get_db_nodes_get_db_nodes_args_doc}
/// Arguments for getDbNodes.
/// {@endtemplate}
/// {@macro pulumi_oracle_get_db_nodes_get_db_nodes_args_doc}
class const GetDbNodesArgs({
  /// The id of the Cloud VM cluster.
  required final pulumi.Input<String> cloudVmClusterId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cloudVmClusterId': cloudVmClusterId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudVmClusterId: pulumi.decodeInput(
        map['cloudVmClusterId'],
        pulumi.decodeString,
      ),
    );
  }
}
