// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ModelDeploymentMonitoringBigQueryTable specifies the BigQuery table name as well as some information of the logs stored in this table.
class const GoogleCloudAiplatformV1beta1ModelDeploymentMonitoringBigQueryTableResponse({
  /// The created BigQuery table to store logs. Customer could do their own query & analysis. Format: `bq://.model_deployment_monitoring_._`
  required final pulumi.Input<String> bigqueryTablePath,

  /// The source of log.
  required final pulumi.Input<String> logSource,

  /// The type of log.
  required final pulumi.Input<String> logType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryTablePath': bigqueryTablePath,
      'logSource': logSource,
      'logType': logType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryTablePath: pulumi.decodeInput(
        map['bigqueryTablePath'],
        pulumi.decodeString,
      ),
      logSource: pulumi.decodeInput(map['logSource'], pulumi.decodeString),
      logType: pulumi.decodeInput(map['logType'], pulumi.decodeString),
    );
  }
}
