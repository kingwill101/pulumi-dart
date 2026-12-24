// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'queue_reservation_plan_settings.dart';

/// Input properties used for looking up and filtering Queue resources.
class const QueueState({
  /// ARN of the queue
  final pulumi.Input<String?>? arn,

  /// Maximum number of jobs your queue can process concurrently. For on-demand queues, the value you enter is constrained by your service quotas for Maximum concurrent jobs, per on-demand queue and Maximum concurrent jobs, per account. For reserved queues, specify the number of jobs you can process concurrently in your reservation plan instead.
  final pulumi.Input<int?>? concurrentJobs,

  /// Description of the queue
  final pulumi.Input<String?>? description,

  /// Unique identifier describing the queue
  final pulumi.Input<String?>? name,

  /// Whether the pricing plan for the queue is on-demand or reserved. Valid values are `ON_DEMAND` or `RESERVED`. Default to `ON_DEMAND`.
  final pulumi.Input<String?>? pricingPlan,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Detail pricing plan of the reserved queue. See below.
  final pulumi.Input<QueueReservationPlanSettings?>? reservationPlanSettings,

  /// Status of the queue. Valid values are `ACTIVE` or `PAUSED`. Default value: `ACTIVE`.
  final pulumi.Input<String?>? status,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'concurrentJobs': ?concurrentJobs,
      'description': ?description,
      'name': ?name,
      'pricingPlan': ?pricingPlan,
      'region': ?region,
      'reservationPlanSettings':
          ?pulumi.Input.mapOptionalInputValue<
            QueueReservationPlanSettings,
            Map<String, dynamic>
          >(reservationPlanSettings, (value) => value.toMap()),
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      concurrentJobs: pulumi.decodeOptionalInput(
        map['concurrentJobs'],
        pulumi.decodeInt,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pricingPlan: pulumi.decodeOptionalInput(
        map['pricingPlan'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      reservationPlanSettings: pulumi.decodeOptionalObjectInput(
        map['reservationPlanSettings'],
        QueueReservationPlanSettings.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
