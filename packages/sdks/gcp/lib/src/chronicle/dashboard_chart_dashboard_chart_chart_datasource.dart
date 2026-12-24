// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DashboardChartDashboardChartChartDatasource({
  /// (Output)
  /// The unique system ID of the query linked to this chart.
  final pulumi.Input<String?>? dashboardQuery,

  /// Name(s) of the datasource used in the chart. Available values include:
  /// 'UDM', 'ENTITY', 'INGESTION_METRICS', 'RULE_DETECTIONS', 'RULESETS',
  /// 'GLOBAL', 'IOC_MATCHES', 'RULES', 'SOAR_CASES', 'SOAR_PLAYBOOKS',
  /// 'SOAR_CASE_HISTORY', 'DATA_TABLE', 'INVESTIGATION', 'INVESTIGATION_FEEDBACK'.
  final pulumi.Input<List<String>?>? dataSources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dashboardQuery': ?dashboardQuery,
      'dataSources': ?dataSources,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dashboardQuery: pulumi.decodeOptionalInput(
        map['dashboardQuery'],
        pulumi.decodeString,
      ),
      dataSources: pulumi.decodeOptionalInput(
        map['dataSources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
