// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSourceParametersDatabricks({
  /// Host name of the Databricks data source.
  required final pulumi.Input<String> host,

  /// Port for the Databricks data source.
  required final pulumi.Input<int> port,

  /// HTTP path of the Databricks data source.
  required final pulumi.Input<String> sqlEndpointPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'host': host,
      'port': port,
      'sqlEndpointPath': sqlEndpointPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      sqlEndpointPath: pulumi.decodeInput(
        map['sqlEndpointPath'],
        pulumi.decodeString,
      ),
    );
  }
}
