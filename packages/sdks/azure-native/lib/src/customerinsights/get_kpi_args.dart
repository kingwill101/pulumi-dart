// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_customerinsights_get_kpi_args_doc}
/// Arguments for getKpi.
/// {@endtemplate}
/// {@macro pulumi_customerinsights_get_kpi_args_doc}
class const GetKpiArgs({
  /// The name of the hub.
  required final pulumi.Input<String> hubName,

  /// The name of the KPI.
  required final pulumi.Input<String> kpiName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hubName': hubName,
      'kpiName': kpiName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hubName: pulumi.decodeInput(map['hubName'], pulumi.decodeString),
      kpiName: pulumi.decodeInput(map['kpiName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
