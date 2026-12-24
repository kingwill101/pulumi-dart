// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSourceParametersRedshift({
  /// ID of the cluster to which to connect.
  final pulumi.Input<String?>? clusterId,

  /// Database to which to connect.
  required final pulumi.Input<String> database,

  /// Host to which to connect.
  final pulumi.Input<String?>? host,

  /// Port to which to connect.
  final pulumi.Input<int?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': ?clusterId,
      'database': database,
      'host': ?host,
      'port': ?port,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
    );
  }
}
