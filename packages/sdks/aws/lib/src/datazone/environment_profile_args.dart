// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_profile_user_parameter.dart';

/// {@template pulumi_datazone_environment_profile_environment_profile_args_doc}
/// The set of arguments for EnvironmentProfile.
/// {@endtemplate}
/// {@macro pulumi_datazone_environment_profile_environment_profile_args_doc}
class const EnvironmentProfileArgs({
  /// ID of the AWS account being used.
  final pulumi.Input<String?>? awsAccountId,

  /// Desired region for environment profile.
  required final pulumi.Input<String> awsAccountRegion,

  /// Description of environment profile.
  final pulumi.Input<String?>? description,

  /// Domain Identifier for environment profile.
  required final pulumi.Input<String> domainIdentifier,

  /// ID of the blueprint which the environment will be created with.
  required final pulumi.Input<String> environmentBlueprintIdentifier,

  /// Name of the environment profile.
  final pulumi.Input<String?>? name,

  /// Project identifier for environment profile.
  required final pulumi.Input<String> projectIdentifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Array of user parameters of the environment profile with the following attributes:
  final pulumi.Input<List<EnvironmentProfileUserParameter>?>? userParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsAccountId': ?awsAccountId,
      'awsAccountRegion': awsAccountRegion,
      'description': ?description,
      'domainIdentifier': domainIdentifier,
      'environmentBlueprintIdentifier': environmentBlueprintIdentifier,
      'name': ?name,
      'projectIdentifier': projectIdentifier,
      'region': ?region,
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
      awsAccountRegion: pulumi.decodeInput(
        map['awsAccountRegion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      domainIdentifier: pulumi.decodeInput(
        map['domainIdentifier'],
        pulumi.decodeString,
      ),
      environmentBlueprintIdentifier: pulumi.decodeInput(
        map['environmentBlueprintIdentifier'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      projectIdentifier: pulumi.decodeInput(
        map['projectIdentifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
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
