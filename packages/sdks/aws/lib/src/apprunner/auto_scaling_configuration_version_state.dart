// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AutoScalingConfigurationVersion resources.
class const AutoScalingConfigurationVersionState({
  /// ARN of this auto scaling configuration version.
  final pulumi.Input<String?>? arn,

  /// Name of the auto scaling configuration.
  final pulumi.Input<String?>? autoScalingConfigurationName,

  /// Revision of this auto scaling configuration.
  final pulumi.Input<int?>? autoScalingConfigurationRevision,

  /// Whether there is an App Runner service associated with this auto scaling configuration.
  final pulumi.Input<bool?>? hasAssociatedService,

  /// Whether the auto scaling configuration is the default for the AWS account and Region.
  final pulumi.Input<bool?>? isDefault,

  /// Whether the auto scaling configuration has the highest `autoScalingConfigurationRevision` among all configurations that share the same `autoScalingConfigurationName`.
  final pulumi.Input<bool?>? latest,

  /// Maximal number of concurrent requests that you want an instance to process. When the number of concurrent requests goes over this limit, App Runner scales up your service.
  final pulumi.Input<int?>? maxConcurrency,

  /// Maximal number of instances that App Runner provisions for your service.
  final pulumi.Input<int?>? maxSize,

  /// Minimal number of instances that App Runner provisions for your service.
  final pulumi.Input<int?>? minSize,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Current state of the auto scaling configuration. An INACTIVE configuration revision has been deleted and can't be used. It is permanently removed some time after deletion.
  final pulumi.Input<String?>? status,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'autoScalingConfigurationName': ?autoScalingConfigurationName,
      'autoScalingConfigurationRevision': ?autoScalingConfigurationRevision,
      'hasAssociatedService': ?hasAssociatedService,
      'isDefault': ?isDefault,
      'latest': ?latest,
      'maxConcurrency': ?maxConcurrency,
      'maxSize': ?maxSize,
      'minSize': ?minSize,
      'region': ?region,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      autoScalingConfigurationName: pulumi.decodeOptionalInput(
        map['autoScalingConfigurationName'],
        pulumi.decodeString,
      ),
      autoScalingConfigurationRevision: pulumi.decodeOptionalInput(
        map['autoScalingConfigurationRevision'],
        pulumi.decodeInt,
      ),
      hasAssociatedService: pulumi.decodeOptionalInput(
        map['hasAssociatedService'],
        pulumi.decodeBool,
      ),
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      latest: pulumi.decodeOptionalInput(map['latest'], pulumi.decodeBool),
      maxConcurrency: pulumi.decodeOptionalInput(
        map['maxConcurrency'],
        pulumi.decodeInt,
      ),
      maxSize: pulumi.decodeOptionalInput(map['maxSize'], pulumi.decodeInt),
      minSize: pulumi.decodeOptionalInput(map['minSize'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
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
