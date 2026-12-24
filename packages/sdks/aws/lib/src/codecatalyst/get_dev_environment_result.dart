// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dev_environment_ide.dart';
import 'get_dev_environment_persistent_storage.dart';
import 'get_dev_environment_repository.dart';

/// Result data returned by getDevEnvironment.
class const GetDevEnvironmentResult({
  /// The user-specified alias for the Dev Environment.
  final String? alias,

  /// The system-generated unique ID of the user who created the Dev Environment.
  final String? creatorId,
  final String? envId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Information about the integrated development environment (IDE) configured for a Dev Environment.
  final List<GetDevEnvironmentIde>? ides,

  /// The amount of time the Dev Environment will run without any activity detected before stopping, in minutes. Only whole integers are allowed. Dev Environments consume compute minutes when running.
  final int? inactivityTimeoutMinutes,

  /// The Amazon EC2 instance type to use for the Dev Environment.
  final String? instanceType,

  /// The time when the Dev Environment was last updated, in coordinated universal time (UTC) timestamp format as specified in [RFC 3339](https://www.rfc-editor.org/rfc/rfc3339#section-5.6).
  final String? lastUpdatedTime,

  /// Information about the amount of storage allocated to the Dev Environment.
  final List<GetDevEnvironmentPersistentStorage>? persistentStorages,
  final String? projectName,
  final String? region,

  /// The source repository that contains the branch to clone into the Dev Environment.
  final List<GetDevEnvironmentRepository>? repositories,
  final String? spaceName,

  /// The current status of the Dev Environment. From: PENDING | RUNNING | STARTING | STOPPING | STOPPED | FAILED | DELETING | DELETED.
  final String? status,

  /// The reason for the status.
  final String? statusReason,
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': ?alias,
      'creatorId': ?creatorId,
      'envId': ?envId,
      'id': ?id,
      'ides': ?switch (ides) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDevEnvironmentIde, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'inactivityTimeoutMinutes': ?inactivityTimeoutMinutes,
      'instanceType': ?instanceType,
      'lastUpdatedTime': ?lastUpdatedTime,
      'persistentStorages': ?switch (persistentStorages) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDevEnvironmentPersistentStorage,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'projectName': ?projectName,
      'region': ?region,
      'repositories': ?switch (repositories) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDevEnvironmentRepository,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'spaceName': ?spaceName,
      'status': ?status,
      'statusReason': ?statusReason,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeOptional(map['alias'], pulumi.decodeString),
      creatorId: pulumi.decodeOptional(map['creatorId'], pulumi.decodeString),
      envId: pulumi.decodeOptional(map['envId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ides: pulumi.decodeOptional(
        map['ides'],
        (value) => pulumi.decodeObjectList(value, GetDevEnvironmentIde.fromMap),
      ),
      inactivityTimeoutMinutes: pulumi.decodeOptional(
        map['inactivityTimeoutMinutes'],
        pulumi.decodeInt,
      ),
      instanceType: pulumi.decodeOptional(
        map['instanceType'],
        pulumi.decodeString,
      ),
      lastUpdatedTime: pulumi.decodeOptional(
        map['lastUpdatedTime'],
        pulumi.decodeString,
      ),
      persistentStorages: pulumi.decodeOptional(
        map['persistentStorages'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDevEnvironmentPersistentStorage.fromMap,
        ),
      ),
      projectName: pulumi.decodeOptional(
        map['projectName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      repositories: pulumi.decodeOptional(
        map['repositories'],
        (value) =>
            pulumi.decodeObjectList(value, GetDevEnvironmentRepository.fromMap),
      ),
      spaceName: pulumi.decodeOptional(map['spaceName'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeOptional(
        map['statusReason'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
