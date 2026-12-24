// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apprunner_auto_scaling_configuration_version_auto_scaling_configuration_version_args_doc}
/// The set of arguments for AutoScalingConfigurationVersion.
/// {@endtemplate}
/// {@macro pulumi_apprunner_auto_scaling_configuration_version_auto_scaling_configuration_version_args_doc}
class const AutoScalingConfigurationVersionArgs({
  /// Name of the auto scaling configuration.
  required final pulumi.Input<String> autoScalingConfigurationName,

  /// Maximal number of concurrent requests that you want an instance to process. When the number of concurrent requests goes over this limit, App Runner scales up your service.
  final pulumi.Input<int?>? maxConcurrency,

  /// Maximal number of instances that App Runner provisions for your service.
  final pulumi.Input<int?>? maxSize,

  /// Minimal number of instances that App Runner provisions for your service.
  final pulumi.Input<int?>? minSize,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoScalingConfigurationName': autoScalingConfigurationName,
      'maxConcurrency': ?maxConcurrency,
      'maxSize': ?maxSize,
      'minSize': ?minSize,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoScalingConfigurationName: pulumi.decodeInput(
        map['autoScalingConfigurationName'],
        pulumi.decodeString,
      ),
      maxConcurrency: pulumi.decodeOptionalInput(
        map['maxConcurrency'],
        pulumi.decodeInt,
      ),
      maxSize: pulumi.decodeOptionalInput(map['maxSize'], pulumi.decodeInt),
      minSize: pulumi.decodeOptionalInput(map['minSize'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
