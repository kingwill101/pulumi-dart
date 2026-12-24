// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_definition.dart';
import 'application_timeouts.dart';

/// {@template pulumi_m2_application_application_args_doc}
/// The set of arguments for Application.
/// {@endtemplate}
/// {@macro pulumi_m2_application_application_args_doc}
class const ApplicationArgs({
  /// Application definition for this application. You can specify either inline JSON or an S3 bucket location.
  required final pulumi.Input<ApplicationDefinition> definition,

  /// Description of the application.
  final pulumi.Input<String?>? description,

  /// Engine type must be `microfocus | bluage`.
  required final pulumi.Input<String> engineType,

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
  final pulumi.Input<ApplicationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'definition':
          pulumi.Input.mapInputValue<
            ApplicationDefinition,
            Map<String, dynamic>
          >(definition, (value) => value.toMap()),
      'description': ?description,
      'engineType': engineType,
      'kmsKeyId': ?kmsKeyId,
      'name': ?name,
      'region': ?region,
      'roleArn': ?roleArn,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      definition: pulumi.decodeObjectInput(
        map['definition'],
        ApplicationDefinition.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      engineType: pulumi.decodeInput(map['engineType'], pulumi.decodeString),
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
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ApplicationTimeouts.fromMap,
      ),
    );
  }
}
