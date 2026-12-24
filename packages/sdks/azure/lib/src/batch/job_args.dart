// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_batch_job_job_args_doc}
/// The set of arguments for Job.
/// {@endtemplate}
/// {@macro pulumi_batch_job_job_args_doc}
class const JobArgs({
  /// The ID of the Batch Pool. Changing this forces a new Batch Job to be created.
  required final pulumi.Input<String> batchPoolId,

  /// Specifies a map of common environment settings applied to this Batch Job. Changing this forces a new Batch Job to be created.
  final pulumi.Input<Map<String, String>?>? commonEnvironmentProperties,

  /// The display name of this Batch Job. Changing this forces a new Batch Job to be created.
  final pulumi.Input<String?>? displayName,

  /// The name which should be used for this Batch Job. Changing this forces a new Batch Job to be created.
  final pulumi.Input<String?>? name,

  /// The priority of this Batch Job, possible values can range from -1000 (lowest) to 1000 (highest). Defaults to `0`.
  final pulumi.Input<int?>? priority,

  /// The number of retries to each Batch Task belongs to this Batch Job. If this is set to `0`, the Batch service does not retry Tasks. If this is set to `-1`, the Batch service retries Batch Tasks without limit.
  final pulumi.Input<int?>? taskRetryMaximum,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchPoolId': batchPoolId,
      'commonEnvironmentProperties': ?commonEnvironmentProperties,
      'displayName': ?displayName,
      'name': ?name,
      'priority': ?priority,
      'taskRetryMaximum': ?taskRetryMaximum,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchPoolId: pulumi.decodeInput(map['batchPoolId'], pulumi.decodeString),
      commonEnvironmentProperties: pulumi.decodeOptionalInput(
        map['commonEnvironmentProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      taskRetryMaximum: pulumi.decodeOptionalInput(
        map['taskRetryMaximum'],
        pulumi.decodeInt,
      ),
    );
  }
}
