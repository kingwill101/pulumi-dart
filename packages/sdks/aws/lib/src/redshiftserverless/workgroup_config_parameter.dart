// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkgroupConfigParameter({
  /// The key of the parameter. The options are `autoMv`, `datestyle`, `enableCaseSensitiveIdentifier`, `enableLargeStringOptIn`, `enableUserActivityLogging`, `queryGroup`, `searchPath`, `requireSsl`, `useFipsSsl`, and [query monitoring metrics](https://docs.aws.amazon.com/redshift/latest/dg/cm-c-wlm-query-monitoring-rules.html#cm-c-wlm-query-monitoring-metrics-serverless) that let you define performance boundaries: `maxQueryCpuTime`, `maxQueryBlocksRead`, `maxScanRowCount`, `maxQueryExecutionTime`, `maxQueryQueueTime`, `maxQueryCpuUsagePercent`, `maxQueryTempBlocksToDisk`, `maxJoinRowCount` and `maxNestedLoopJoinRowCount`.
  required final pulumi.Input<String> parameterKey,

  /// The value of the parameter to set.
  required final pulumi.Input<String> parameterValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameterKey': parameterKey,
      'parameterValue': parameterValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameterKey: pulumi.decodeInput(
        map['parameterKey'],
        pulumi.decodeString,
      ),
      parameterValue: pulumi.decodeInput(
        map['parameterValue'],
        pulumi.decodeString,
      ),
    );
  }
}
