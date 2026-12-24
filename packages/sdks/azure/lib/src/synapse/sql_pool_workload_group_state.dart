// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SqlPoolWorkloadGroup resources.
class const SqlPoolWorkloadGroupState({
  /// The workload group importance level. Defaults to `normal`.
  final pulumi.Input<String?>? importance,

  /// The workload group cap percentage resource.
  final pulumi.Input<int?>? maxResourcePercent,

  /// The workload group request maximum grant percentage. Defaults to `3`.
  final pulumi.Input<double?>? maxResourcePercentPerRequest,

  /// The workload group minimum percentage resource.
  final pulumi.Input<int?>? minResourcePercent,

  /// The workload group request minimum grant percentage.
  final pulumi.Input<double?>? minResourcePercentPerRequest,

  /// The name which should be used for this Synapse SQL Pool Workload Group. Changing this forces a new Synapse SQL Pool Workload Group to be created.
  final pulumi.Input<String?>? name,

  /// The workload group query execution timeout.
  final pulumi.Input<int?>? queryExecutionTimeoutInSeconds,

  /// The ID of the Synapse SQL Pool. Changing this forces a new Synapse SQL Pool Workload Group to be created.
  final pulumi.Input<String?>? sqlPoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'importance': ?importance,
      'maxResourcePercent': ?maxResourcePercent,
      'maxResourcePercentPerRequest': ?maxResourcePercentPerRequest,
      'minResourcePercent': ?minResourcePercent,
      'minResourcePercentPerRequest': ?minResourcePercentPerRequest,
      'name': ?name,
      'queryExecutionTimeoutInSeconds': ?queryExecutionTimeoutInSeconds,
      'sqlPoolId': ?sqlPoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      importance: pulumi.decodeOptionalInput(
        map['importance'],
        pulumi.decodeString,
      ),
      maxResourcePercent: pulumi.decodeOptionalInput(
        map['maxResourcePercent'],
        pulumi.decodeInt,
      ),
      maxResourcePercentPerRequest: pulumi.decodeOptionalInput(
        map['maxResourcePercentPerRequest'],
        pulumi.decodeNumber,
      ),
      minResourcePercent: pulumi.decodeOptionalInput(
        map['minResourcePercent'],
        pulumi.decodeInt,
      ),
      minResourcePercentPerRequest: pulumi.decodeOptionalInput(
        map['minResourcePercentPerRequest'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      queryExecutionTimeoutInSeconds: pulumi.decodeOptionalInput(
        map['queryExecutionTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
      sqlPoolId: pulumi.decodeOptionalInput(
        map['sqlPoolId'],
        pulumi.decodeString,
      ),
    );
  }
}
