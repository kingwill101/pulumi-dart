// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_database_ca_get_database_ca_args_doc}
/// Arguments for getDatabaseCa.
/// {@endtemplate}
/// {@macro pulumi_index_get_database_ca_get_database_ca_args_doc}
class const GetDatabaseCaArgs({
  /// The ID of the source database cluster.
  required final pulumi.Input<String> clusterId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'clusterId': clusterId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
    );
  }
}
