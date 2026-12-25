import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFunction.
class const GetFunctionResult({
  final String? commands,
  final String? createdAt,
  final String? deploymentId,
  final bool? enabled,
  final String? entrypoint,
  final List<String>? events,
  final List<String>? executes,
  final String? id,
  final int? interval,
  final bool? logging,
  final String? name,
  final String? projectId,
  final String? runtime,
  final String? schedule,
  final List<String>? scopes,
  final int? timeout,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commands': ?commands,
      'createdAt': ?createdAt,
      'deploymentId': ?deploymentId,
      'enabled': ?enabled,
      'entrypoint': ?entrypoint,
      'events': ?events,
      'executes': ?executes,
      'id': ?id,
      'interval': ?interval,
      'logging': ?logging,
      'name': ?name,
      'projectId': ?projectId,
      'runtime': ?runtime,
      'schedule': ?schedule,
      'scopes': ?scopes,
      'timeout': ?timeout,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commands: pulumi.decodeOptional(map['commands'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      deploymentId: pulumi.decodeOptional(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      entrypoint: pulumi.decodeOptional(map['entrypoint'], pulumi.decodeString),
      events: pulumi.decodeOptional(
        map['events'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      executes: pulumi.decodeOptional(
        map['executes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      interval: pulumi.decodeOptional(map['interval'], pulumi.decodeInt),
      logging: pulumi.decodeOptional(map['logging'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      projectId: pulumi.decodeOptional(map['projectId'], pulumi.decodeString),
      runtime: pulumi.decodeOptional(map['runtime'], pulumi.decodeString),
      schedule: pulumi.decodeOptional(map['schedule'], pulumi.decodeString),
      scopes: pulumi.decodeOptional(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      timeout: pulumi.decodeOptional(map['timeout'], pulumi.decodeInt),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
