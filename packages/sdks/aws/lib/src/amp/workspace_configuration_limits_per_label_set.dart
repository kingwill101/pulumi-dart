// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workspace_configuration_limits_per_label_set_limits.dart';

class const WorkspaceConfigurationLimitsPerLabelSet({
  /// Map of label key-value pairs that identify the metrics to which the limits apply. An empty map represents the default bucket for metrics that don't match any other label set.
  required final pulumi.Input<Map<String, String>> labelSet,

  /// Configuration block for the limits to apply to the specified label set. Detailed below.
  required final pulumi.Input<WorkspaceConfigurationLimitsPerLabelSetLimits>
  limits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'labelSet': labelSet,
      'limits':
          pulumi.Input.mapInputValue<
            WorkspaceConfigurationLimitsPerLabelSetLimits,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labelSet: pulumi.decodeInput(
        map['labelSet'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      limits: pulumi.decodeObjectInput(
        map['limits'],
        WorkspaceConfigurationLimitsPerLabelSetLimits.fromMap,
      ),
    );
  }
}
