import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWafRule.
class const GetWafRuleResult({
  final int? attempts,
  final int? attemptsInterval,
  final String? challengeType,
  final List<String>? conditions,
  final String? createdAt,
  final String? description,
  final int? difficulty,
  final bool? enabled,
  final String? id,
  final int? interval,
  final String? key,
  final int? limit,
  final String? location,
  final int? maxBucketSize,
  final String? name,
  final int? priority,
  final String? projectId,
  final String? resourceId,
  final String? resourceType,
  final int? statusCode,
  final String? strategy,
  final int? ttl,
  final String? type,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attempts': ?attempts,
      'attemptsInterval': ?attemptsInterval,
      'challengeType': ?challengeType,
      'conditions': ?conditions,
      'createdAt': ?createdAt,
      'description': ?description,
      'difficulty': ?difficulty,
      'enabled': ?enabled,
      'id': ?id,
      'interval': ?interval,
      'key': ?key,
      'limit': ?limit,
      'location': ?location,
      'maxBucketSize': ?maxBucketSize,
      'name': ?name,
      'priority': ?priority,
      'projectId': ?projectId,
      'resourceId': ?resourceId,
      'resourceType': ?resourceType,
      'statusCode': ?statusCode,
      'strategy': ?strategy,
      'ttl': ?ttl,
      'type': ?type,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attempts: pulumi.decodeOptional(map['attempts'], pulumi.decodeInt),
      attemptsInterval: pulumi.decodeOptional(
        map['attemptsInterval'],
        pulumi.decodeInt,
      ),
      challengeType: pulumi.decodeOptional(
        map['challengeType'],
        pulumi.decodeString,
      ),
      conditions: pulumi.decodeOptional(
        map['conditions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      difficulty: pulumi.decodeOptional(map['difficulty'], pulumi.decodeInt),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      interval: pulumi.decodeOptional(map['interval'], pulumi.decodeInt),
      key: pulumi.decodeOptional(map['key'], pulumi.decodeString),
      limit: pulumi.decodeOptional(map['limit'], pulumi.decodeInt),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maxBucketSize: pulumi.decodeOptional(
        map['maxBucketSize'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeInt),
      projectId: pulumi.decodeOptional(map['projectId'], pulumi.decodeString),
      resourceId: pulumi.decodeOptional(map['resourceId'], pulumi.decodeString),
      resourceType: pulumi.decodeOptional(
        map['resourceType'],
        pulumi.decodeString,
      ),
      statusCode: pulumi.decodeOptional(map['statusCode'], pulumi.decodeInt),
      strategy: pulumi.decodeOptional(map['strategy'], pulumi.decodeString),
      ttl: pulumi.decodeOptional(map['ttl'], pulumi.decodeInt),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
