// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_experience_configuration.dart';
import 'get_experience_endpoint.dart';

/// Result data returned by getExperience.
class const GetExperienceResult({
  /// ARN of the Experience.
  final String? arn,

  /// Block that specifies the configuration information for your Amazon Kendra Experience. This includes `contentSourceConfiguration`, which specifies the data source IDs and/or FAQ IDs, and `userIdentityConfiguration`, which specifies the user or group information to grant access to your Amazon Kendra Experience.
  final List<GetExperienceConfiguration>? configurations,

  /// Unix datetime that the Experience was created.
  final String? createdAt,

  /// Description of the Experience.
  final String? description,

  /// Shows the endpoint URLs for your Amazon Kendra Experiences. The URLs are unique and fully hosted by AWS.
  final List<GetExperienceEndpoint>? endpoints,

  /// Reason your Amazon Kendra Experience could not properly process.
  final String? errorMessage,
  final String? experienceId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? indexId,

  /// Name of the Experience.
  final String? name,
  final String? region,

  /// Shows the ARN of a role with permission to access `Query` API, `QuerySuggestions` API, `SubmitFeedback` API, and AWS SSO that stores your user and group information.
  final String? roleArn,

  /// Current processing status of your Amazon Kendra Experience. When the status is `ACTIVE`, your Amazon Kendra Experience is ready to use. When the status is `FAILED`, the `errorMessage` field contains the reason that this failed.
  final String? status,

  /// Date and time that the Experience was last updated.
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'configurations': ?switch (configurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetExperienceConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createdAt': ?createdAt,
      'description': ?description,
      'endpoints': ?switch (endpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetExperienceEndpoint, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'errorMessage': ?errorMessage,
      'experienceId': ?experienceId,
      'id': ?id,
      'indexId': ?indexId,
      'name': ?name,
      'region': ?region,
      'roleArn': ?roleArn,
      'status': ?status,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      configurations: pulumi.decodeOptional(
        map['configurations'],
        (value) =>
            pulumi.decodeObjectList(value, GetExperienceConfiguration.fromMap),
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      endpoints: pulumi.decodeOptional(
        map['endpoints'],
        (value) =>
            pulumi.decodeObjectList(value, GetExperienceEndpoint.fromMap),
      ),
      errorMessage: pulumi.decodeOptional(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      experienceId: pulumi.decodeOptional(
        map['experienceId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      indexId: pulumi.decodeOptional(map['indexId'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptional(map['roleArn'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
