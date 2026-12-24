// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dev_environment_ides.dart';
import 'dev_environment_persistent_storage.dart';
import 'dev_environment_repository.dart';

/// {@template pulumi_codecatalyst_dev_environment_dev_environment_args_doc}
/// The set of arguments for DevEnvironment.
/// {@endtemplate}
/// {@macro pulumi_codecatalyst_dev_environment_dev_environment_args_doc}
class const DevEnvironmentArgs({
  final pulumi.Input<String?>? alias,

  /// Information about the integrated development environment (IDE) configured for a Dev Environment.
  required final pulumi.Input<DevEnvironmentIdes> ides,

  /// The amount of time the Dev Environment will run without any activity detected before stopping, in minutes. Only whole integers are allowed. Dev Environments consume compute minutes when running.
  final pulumi.Input<int?>? inactivityTimeoutMinutes,

  /// The Amazon EC2 instance type to use for the Dev Environment. Valid values include dev.standard1.small,dev.standard1.medium,dev.standard1.large,dev.standard1.xlarge
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> instanceType,

  /// Information about the amount of storage allocated to the Dev Environment.
  required final pulumi.Input<DevEnvironmentPersistentStorage>
  persistentStorage,

  /// The name of the project in the space.
  required final pulumi.Input<String> projectName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The source repository that contains the branch to clone into the Dev Environment.
  final pulumi.Input<List<DevEnvironmentRepository>?>? repositories,

  /// The name of the space.
  required final pulumi.Input<String> spaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': ?alias,
      'ides':
          pulumi.Input.mapInputValue<DevEnvironmentIdes, Map<String, dynamic>>(
            ides,
            (value) => value.toMap(),
          ),
      'inactivityTimeoutMinutes': ?inactivityTimeoutMinutes,
      'instanceType': instanceType,
      'persistentStorage':
          pulumi.Input.mapInputValue<
            DevEnvironmentPersistentStorage,
            Map<String, dynamic>
          >(persistentStorage, (value) => value.toMap()),
      'projectName': projectName,
      'region': ?region,
      'repositories':
          ?pulumi.Input.mapOptionalInputValue<
            List<DevEnvironmentRepository>,
            List<Map<String, dynamic>>
          >(
            repositories,
            (value) =>
                pulumi.Input.encodeList<
                  DevEnvironmentRepository,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'spaceName': spaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeOptionalInput(map['alias'], pulumi.decodeString),
      ides: pulumi.decodeObjectInput(map['ides'], DevEnvironmentIdes.fromMap),
      inactivityTimeoutMinutes: pulumi.decodeOptionalInput(
        map['inactivityTimeoutMinutes'],
        pulumi.decodeInt,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      persistentStorage: pulumi.decodeObjectInput(
        map['persistentStorage'],
        DevEnvironmentPersistentStorage.fromMap,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      repositories: pulumi.decodeOptionalInput(
        map['repositories'],
        (value) =>
            pulumi.decodeObjectList(value, DevEnvironmentRepository.fromMap),
      ),
      spaceName: pulumi.decodeInput(map['spaceName'], pulumi.decodeString),
    );
  }
}
