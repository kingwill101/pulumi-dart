// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_profile_user_parameter.dart';

/// Input properties used for looking up and filtering EnvironmentProfile resources.
class const EnvironmentProfileState({
  /// ID of the AWS account being used.
  final pulumi.Input<String?>? awsAccountId,

  /// Desired region for environment profile.
  final pulumi.Input<String?>? awsAccountRegion,

  /// Creation time of environment profile.
  final pulumi.Input<String?>? createdAt,

  /// Creator of environment profile.
  final pulumi.Input<String?>? createdBy,

  /// Description of environment profile.
  final pulumi.Input<String?>? description,

  /// Domain Identifier for environment profile.
  final pulumi.Input<String?>? domainIdentifier,

  /// ID of the blueprint which the environment will be created with.
  final pulumi.Input<String?>? environmentBlueprintIdentifier,

  /// Name of the environment profile.
  final pulumi.Input<String?>? name,

  /// Project identifier for environment profile.
  final pulumi.Input<String?>? projectIdentifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Time of last update to environment profile.
  final pulumi.Input<String?>? updatedAt,

  /// Array of user parameters of the environment profile with the following attributes:
  final pulumi.Input<List<EnvironmentProfileUserParameter>?>? userParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsAccountId': ?awsAccountId,
      'awsAccountRegion': ?awsAccountRegion,
      'createdAt': ?createdAt,
      'createdBy': ?createdBy,
      'description': ?description,
      'domainIdentifier': ?domainIdentifier,
      'environmentBlueprintIdentifier': ?environmentBlueprintIdentifier,
      'name': ?name,
      'projectIdentifier': ?projectIdentifier,
      'region': ?region,
      'updatedAt': ?updatedAt,
      'userParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentProfileUserParameter>,
            List<Map<String, dynamic>>
          >(
            userParameters,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentProfileUserParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      awsAccountRegion: pulumi.decodeOptionalInput(
        map['awsAccountRegion'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      createdBy: pulumi.decodeOptionalInput(
        map['createdBy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      domainIdentifier: pulumi.decodeOptionalInput(
        map['domainIdentifier'],
        pulumi.decodeString,
      ),
      environmentBlueprintIdentifier: pulumi.decodeOptionalInput(
        map['environmentBlueprintIdentifier'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      projectIdentifier: pulumi.decodeOptionalInput(
        map['projectIdentifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      userParameters: pulumi.decodeOptionalInput(
        map['userParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          EnvironmentProfileUserParameter.fromMap,
        ),
      ),
    );
  }
}
