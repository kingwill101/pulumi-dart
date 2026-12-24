// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_definition.dart';
import 'application_timeouts.dart';

/// Input properties used for looking up and filtering Application resources.
class const ApplicationState({
  /// ID of the Application.
  final pulumi.Input<String?>? applicationId,

  /// ARN of the Application.
  final pulumi.Input<String?>? arn,

  /// Current version of the application deployed.
  final pulumi.Input<int?>? currentVersion,

  /// Application definition for this application. You can specify either inline JSON or an S3 bucket location.
  final pulumi.Input<ApplicationDefinition?>? definition,

  /// Description of the application.
  final pulumi.Input<String?>? description,

  /// Engine type must be `microfocus | bluage`.
  final pulumi.Input<String?>? engineType,

  /// KMS Key to use for the Application.
  final pulumi.Input<String?>? kmsKeyId,

  /// Unique identifier of the application.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of role for application to use to access AWS resources.
  final pulumi.Input<String?>? roleArn,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<ApplicationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'arn': ?arn,
      'currentVersion': ?currentVersion,
      'definition':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationDefinition,
            Map<String, dynamic>
          >(definition, (value) => value.toMap()),
      'description': ?description,
      'engineType': ?engineType,
      'kmsKeyId': ?kmsKeyId,
      'name': ?name,
      'region': ?region,
      'roleArn': ?roleArn,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      currentVersion: pulumi.decodeOptionalInput(
        map['currentVersion'],
        pulumi.decodeInt,
      ),
      definition: pulumi.decodeOptionalObjectInput(
        map['definition'],
        ApplicationDefinition.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      engineType: pulumi.decodeOptionalInput(
        map['engineType'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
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
        ApplicationTimeouts.fromMap,
      ),
    );
  }
}
