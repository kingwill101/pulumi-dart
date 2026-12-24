// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'provisioned_model_throughput_timeouts.dart';

/// Input properties used for looking up and filtering ProvisionedModelThroughput resources.
class const ProvisionedModelThroughputState({
  /// Commitment duration requested for the Provisioned Throughput. For custom models, you can purchase on-demand Provisioned Throughput by omitting this argument. Valid values: `OneMonth`, `SixMonths`.
  final pulumi.Input<String?>? commitmentDuration,

  /// ARN of the model to associate with this Provisioned Throughput.
  final pulumi.Input<String?>? modelArn,

  /// Number of model units to allocate. A model unit delivers a specific throughput level for the specified model.
  final pulumi.Input<int?>? modelUnits,

  /// ARN of the Provisioned Throughput.
  final pulumi.Input<String?>? provisionedModelArn,

  /// Unique name for this Provisioned Throughput.
  final pulumi.Input<String?>? provisionedModelName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<ProvisionedModelThroughputTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commitmentDuration': ?commitmentDuration,
      'modelArn': ?modelArn,
      'modelUnits': ?modelUnits,
      'provisionedModelArn': ?provisionedModelArn,
      'provisionedModelName': ?provisionedModelName,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ProvisionedModelThroughputTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commitmentDuration: pulumi.decodeOptionalInput(
        map['commitmentDuration'],
        pulumi.decodeString,
      ),
      modelArn: pulumi.decodeOptionalInput(
        map['modelArn'],
        pulumi.decodeString,
      ),
      modelUnits: pulumi.decodeOptionalInput(
        map['modelUnits'],
        pulumi.decodeInt,
      ),
      provisionedModelArn: pulumi.decodeOptionalInput(
        map['provisionedModelArn'],
        pulumi.decodeString,
      ),
      provisionedModelName: pulumi.decodeOptionalInput(
        map['provisionedModelName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ProvisionedModelThroughputTimeouts.fromMap,
      ),
    );
  }
}
