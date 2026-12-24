// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_environment_monitor.dart';

/// Result data returned by getEnvironment.
class const GetEnvironmentResult({
  final String? applicationId,

  /// ARN of the environment.
  final String? arn,

  /// Name of the environment.
  final String? description,
  final String? environmentId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Set of Amazon CloudWatch alarms to monitor during the deployment process.
  final List<GetEnvironmentMonitor>? monitors,

  /// Name of the environment.
  final String? name,
  final String? region,

  /// State of the environment. Possible values are `READY_FOR_DEPLOYMENT`, `DEPLOYING`, `ROLLING_BACK` or `ROLLED_BACK`.
  final String? state,

  /// Map of tags for the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'arn': ?arn,
      'description': ?description,
      'environmentId': ?environmentId,
      'id': ?id,
      'monitors': ?switch (monitors) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetEnvironmentMonitor, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'name': ?name,
      'region': ?region,
      'state': ?state,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptional(
        map['applicationId'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      environmentId: pulumi.decodeOptional(
        map['environmentId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      monitors: pulumi.decodeOptional(
        map['monitors'],
        (value) =>
            pulumi.decodeObjectList(value, GetEnvironmentMonitor.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
