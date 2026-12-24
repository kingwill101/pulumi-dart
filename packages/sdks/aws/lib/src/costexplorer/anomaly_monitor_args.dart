// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_costexplorer_anomaly_monitor_anomaly_monitor_args_doc}
/// The set of arguments for AnomalyMonitor.
/// {@endtemplate}
/// {@macro pulumi_costexplorer_anomaly_monitor_anomaly_monitor_args_doc}
class const AnomalyMonitorArgs({
  /// The dimensions to evaluate. Valid values: `COST_CATEGORY`, `LINKED_ACCOUNT`, `SERVICE`, `TAG`.
  final pulumi.Input<String?>? monitorDimension,

  /// A valid JSON representation for the [Expression](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html) object.
  final pulumi.Input<String?>? monitorSpecification,

  /// The possible type values. Valid values: `DIMENSIONAL` | `CUSTOM`.
  required final pulumi.Input<String> monitorType,

  /// The name of the monitor.
  final pulumi.Input<String?>? name,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'monitorDimension': ?monitorDimension,
      'monitorSpecification': ?monitorSpecification,
      'monitorType': monitorType,
      'name': ?name,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      monitorDimension: pulumi.decodeOptionalInput(
        map['monitorDimension'],
        pulumi.decodeString,
      ),
      monitorSpecification: pulumi.decodeOptionalInput(
        map['monitorSpecification'],
        pulumi.decodeString,
      ),
      monitorType: pulumi.decodeInput(map['monitorType'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
