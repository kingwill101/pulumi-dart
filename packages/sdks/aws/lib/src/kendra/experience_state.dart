// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'experience_configuration.dart';
import 'experience_endpoint.dart';

/// Input properties used for looking up and filtering Experience resources.
class const ExperienceState({
  /// ARN of the Experience.
  final pulumi.Input<String?>? arn,

  /// Configuration information for your Amazon Kendra experience. The provider will only perform drift detection of its value when present in a configuration. Detailed below.
  final pulumi.Input<ExperienceConfiguration?>? configuration,

  /// Description for your Amazon Kendra experience.
  final pulumi.Input<String?>? description,

  /// Shows the endpoint URLs for your Amazon Kendra experiences. The URLs are unique and fully hosted by AWS.
  final pulumi.Input<List<ExperienceEndpoint>?>? endpoints,

  /// Unique identifier of the experience.
  final pulumi.Input<String?>? experienceId,

  /// Identifier of the index for your Amazon Kendra experience.
  final pulumi.Input<String?>? indexId,

  /// Name for your Amazon Kendra experience.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  ///
  /// &gt; **NOTE:** By default of the AWS Kendra API, updates to an existing `aws.kendra.Experience` resource (e.g. updating the `name`) will also update the `configuration.content_source_configuration.direct_put_content` parameter to `false` if not already provided.
  final pulumi.Input<String?>? region,

  /// ARN of a role with permission to access `Query API`, `QuerySuggestions API`, `SubmitFeedback API`, and `AWS SSO` that stores your user and group information. For more information, see [IAM roles for Amazon Kendra](https://docs.aws.amazon.com/kendra/latest/dg/iam-roles.html).
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? roleArn,

  /// Current processing status of your Amazon Kendra experience.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            ExperienceConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'description': ?description,
      'endpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExperienceEndpoint>,
            List<Map<String, dynamic>>
          >(
            endpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ExperienceEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'experienceId': ?experienceId,
      'indexId': ?indexId,
      'name': ?name,
      'region': ?region,
      'roleArn': ?roleArn,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        ExperienceConfiguration.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        (value) => pulumi.decodeObjectList(value, ExperienceEndpoint.fromMap),
      ),
      experienceId: pulumi.decodeOptionalInput(
        map['experienceId'],
        pulumi.decodeString,
      ),
      indexId: pulumi.decodeOptionalInput(map['indexId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
