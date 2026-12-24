// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_source_relational_database_config_http_endpoint_config.dart';

class const DataSourceRelationalDatabaseConfig({
  /// Amazon RDS HTTP endpoint configuration. See `httpEndpointConfig` Block for details.
  final pulumi.Input<DataSourceRelationalDatabaseConfigHttpEndpointConfig?>?
  httpEndpointConfig,

  /// Source type for the relational database. Valid values: `RDS_HTTP_ENDPOINT`.
  final pulumi.Input<String?>? sourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpEndpointConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceRelationalDatabaseConfigHttpEndpointConfig,
            Map<String, dynamic>
          >(httpEndpointConfig, (value) => value.toMap()),
      'sourceType': ?sourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpEndpointConfig: pulumi.decodeOptionalObjectInput(
        map['httpEndpointConfig'],
        DataSourceRelationalDatabaseConfigHttpEndpointConfig.fromMap,
      ),
      sourceType: pulumi.decodeOptionalInput(
        map['sourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
