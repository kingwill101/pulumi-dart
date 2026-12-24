// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mysql_source_config_response_datastream_v1alpha1.dart';
import 'oracle_source_config_response_datastream_v1alpha1.dart';

/// The configuration of the stream source.
class const SourceConfigResponseDatastreamV1alpha1({
  /// MySQL data source configuration
  required final pulumi.Input<MysqlSourceConfigResponseDatastreamV1alpha1>
  mysqlSourceConfig,

  /// Oracle data source configuration
  required final pulumi.Input<OracleSourceConfigResponseDatastreamV1alpha1>
  oracleSourceConfig,

  /// Source connection profile identifier.
  required final pulumi.Input<String> sourceConnectionProfileName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mysqlSourceConfig':
          pulumi.Input.mapInputValue<
            MysqlSourceConfigResponseDatastreamV1alpha1,
            Map<String, dynamic>
          >(mysqlSourceConfig, (value) => value.toMap()),
      'oracleSourceConfig':
          pulumi.Input.mapInputValue<
            OracleSourceConfigResponseDatastreamV1alpha1,
            Map<String, dynamic>
          >(oracleSourceConfig, (value) => value.toMap()),
      'sourceConnectionProfileName': sourceConnectionProfileName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mysqlSourceConfig: pulumi.decodeObjectInput(
        map['mysqlSourceConfig'],
        MysqlSourceConfigResponseDatastreamV1alpha1.fromMap,
      ),
      oracleSourceConfig: pulumi.decodeObjectInput(
        map['oracleSourceConfig'],
        OracleSourceConfigResponseDatastreamV1alpha1.fromMap,
      ),
      sourceConnectionProfileName: pulumi.decodeInput(
        map['sourceConnectionProfileName'],
        pulumi.decodeString,
      ),
    );
  }
}
