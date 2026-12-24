// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dev_environment_ides.dart';
import 'dev_environment_persistent_storage.dart';
import 'dev_environment_repository.dart';

/// Input properties used for looking up and filtering DevEnvironment resources.
class const DevEnvironmentState({
  final pulumi.Input<String?>? alias,

  /// Information about the integrated development environment (IDE) configured for a Dev Environment.
  final pulumi.Input<DevEnvironmentIdes?>? ides,

  /// The amount of time the Dev Environment will run without any activity detected before stopping, in minutes. Only whole integers are allowed. Dev Environments consume compute minutes when running.
  final pulumi.Input<int?>? inactivityTimeoutMinutes,

  /// The Amazon EC2 instance type to use for the Dev Environment. Valid values include dev.standard1.small,dev.standard1.medium,dev.standard1.large,dev.standard1.xlarge
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? instanceType,

  /// Information about the amount of storage allocated to the Dev Environment.
  final pulumi.Input<DevEnvironmentPersistentStorage?>? persistentStorage,

  /// The name of the project in the space.
  final pulumi.Input<String?>? projectName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The source repository that contains the branch to clone into the Dev Environment.
  final pulumi.Input<List<DevEnvironmentRepository>?>? repositories,

  /// The name of the space.
  final pulumi.Input<String?>? spaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': ?alias,
      'ides':
          ?pulumi.Input.mapOptionalInputValue<
            DevEnvironmentIdes,
            Map<String, dynamic>
          >(ides, (value) => value.toMap()),
      'inactivityTimeoutMinutes': ?inactivityTimeoutMinutes,
      'instanceType': ?instanceType,
      'persistentStorage':
          ?pulumi.Input.mapOptionalInputValue<
            DevEnvironmentPersistentStorage,
            Map<String, dynamic>
          >(persistentStorage, (value) => value.toMap()),
      'projectName': ?projectName,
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
      'spaceName': ?spaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeOptionalInput(map['alias'], pulumi.decodeString),
      ides: pulumi.decodeOptionalObjectInput(
        map['ides'],
        DevEnvironmentIdes.fromMap,
      ),
      inactivityTimeoutMinutes: pulumi.decodeOptionalInput(
        map['inactivityTimeoutMinutes'],
        pulumi.decodeInt,
      ),
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      persistentStorage: pulumi.decodeOptionalObjectInput(
        map['persistentStorage'],
        DevEnvironmentPersistentStorage.fromMap,
      ),
      projectName: pulumi.decodeOptionalInput(
        map['projectName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      repositories: pulumi.decodeOptionalInput(
        map['repositories'],
        (value) =>
            pulumi.decodeObjectList(value, DevEnvironmentRepository.fromMap),
      ),
      spaceName: pulumi.decodeOptionalInput(
        map['spaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
