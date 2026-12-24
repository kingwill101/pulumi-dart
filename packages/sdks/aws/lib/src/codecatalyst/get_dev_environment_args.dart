// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dev_environment_repository.dart';

/// {@template pulumi_codecatalyst_get_dev_environment_get_dev_environment_args_doc}
/// Arguments for getDevEnvironment.
/// {@endtemplate}
/// {@macro pulumi_codecatalyst_get_dev_environment_get_dev_environment_args_doc}
class const GetDevEnvironmentArgs({
  /// The user-specified alias for the Dev Environment.
  final pulumi.Input<String?>? alias,

  /// The system-generated unique ID of the user who created the Dev Environment.
  final pulumi.Input<String?>? creatorId,

  /// - (Required) The system-generated unique ID of the Dev Environment for which you want to view information. To retrieve a list of Dev Environment IDs, use [ListDevEnvironments](https://docs.aws.amazon.com/codecatalyst/latest/APIReference/API_ListDevEnvironments.html).
  required final pulumi.Input<String> envId,

  /// The name of the project in the space.
  required final pulumi.Input<String> projectName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The source repository that contains the branch to clone into the Dev Environment.
  final pulumi.Input<List<GetDevEnvironmentRepository>?>? repositories,

  /// The name of the space.
  required final pulumi.Input<String> spaceName,
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': ?alias,
      'creatorId': ?creatorId,
      'envId': envId,
      'projectName': projectName,
      'region': ?region,
      'repositories':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetDevEnvironmentRepository>,
            List<Map<String, dynamic>>
          >(
            repositories,
            (value) =>
                pulumi.Input.encodeList<
                  GetDevEnvironmentRepository,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'spaceName': spaceName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeOptionalInput(map['alias'], pulumi.decodeString),
      creatorId: pulumi.decodeOptionalInput(
        map['creatorId'],
        pulumi.decodeString,
      ),
      envId: pulumi.decodeInput(map['envId'], pulumi.decodeString),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      repositories: pulumi.decodeOptionalInput(
        map['repositories'],
        (value) =>
            pulumi.decodeObjectList(value, GetDevEnvironmentRepository.fromMap),
      ),
      spaceName: pulumi.decodeInput(map['spaceName'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
