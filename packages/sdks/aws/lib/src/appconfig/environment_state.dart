// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_monitor.dart';

/// Input properties used for looking up and filtering Environment resources.
class const EnvironmentState({
  /// AppConfig application ID. Must be between 4 and 7 characters in length.
  final pulumi.Input<String?>? applicationId,

  /// ARN of the AppConfig Environment.
  final pulumi.Input<String?>? arn,

  /// Description of the environment. Can be at most 1024 characters.
  final pulumi.Input<String?>? description,

  /// AppConfig environment ID.
  final pulumi.Input<String?>? environmentId,

  /// Set of Amazon CloudWatch alarms to monitor during the deployment process. Maximum of 5. See Monitor below for more details.
  final pulumi.Input<List<EnvironmentMonitor>?>? monitors,

  /// Name for the environment. Must be between 1 and 64 characters in length.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// State of the environment. Possible values are `READY_FOR_DEPLOYMENT`, `DEPLOYING`, `ROLLING_BACK` or `ROLLED_BACK`.
  final pulumi.Input<String?>? state,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'arn': ?arn,
      'description': ?description,
      'environmentId': ?environmentId,
      'monitors':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentMonitor>,
            List<Map<String, dynamic>>
          >(
            monitors,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentMonitor,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'region': ?region,
      'state': ?state,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      environmentId: pulumi.decodeOptionalInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      monitors: pulumi.decodeOptionalInput(
        map['monitors'],
        (value) => pulumi.decodeObjectList(value, EnvironmentMonitor.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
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
