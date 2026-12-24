// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_spark_metastore_service_config.dart';
import 'connection_spark_spark_history_server_config.dart';

class const ConnectionSpark({
  /// Dataproc Metastore Service configuration for the connection.
  /// Structure is documented below.
  final pulumi.Input<ConnectionSparkMetastoreServiceConfig?>?
  metastoreServiceConfig,

  /// (Output)
  /// The account ID of the service created for the purpose of this connection.
  final pulumi.Input<String?>? serviceAccountId,

  /// Spark History Server configuration for the connection.
  /// Structure is documented below.
  final pulumi.Input<ConnectionSparkSparkHistoryServerConfig?>?
  sparkHistoryServerConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metastoreServiceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionSparkMetastoreServiceConfig,
            Map<String, dynamic>
          >(metastoreServiceConfig, (value) => value.toMap()),
      'serviceAccountId': ?serviceAccountId,
      'sparkHistoryServerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionSparkSparkHistoryServerConfig,
            Map<String, dynamic>
          >(sparkHistoryServerConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metastoreServiceConfig: pulumi.decodeOptionalObjectInput(
        map['metastoreServiceConfig'],
        ConnectionSparkMetastoreServiceConfig.fromMap,
      ),
      serviceAccountId: pulumi.decodeOptionalInput(
        map['serviceAccountId'],
        pulumi.decodeString,
      ),
      sparkHistoryServerConfig: pulumi.decodeOptionalObjectInput(
        map['sparkHistoryServerConfig'],
        ConnectionSparkSparkHistoryServerConfig.fromMap,
      ),
    );
  }
}
