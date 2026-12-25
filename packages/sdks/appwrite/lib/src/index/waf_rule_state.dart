import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering WafRule resources.
class const WafRuleState({
  /// How many wrong passwords one visitor, counted by IP, may enter per attemptsInterval before having to wait, from 1 to 100. Defaults to 10 for password challenges; not accepted for compute challenges or other types.
  final pulumi.Input<int?>? attempts,

  /// The window, in seconds, over which attempts are counted, from 60 to 86400. Defaults to 300 for password challenges; not accepted for compute challenges or other types.
  final pulumi.Input<int?>? attemptsInterval,

  /// The challenge a matching visitor must pass: compute, a proof-of-work challenge, or password, a password the visitor enters. Password challenges apply to functions and sites only, not to the project API. Defaults to compute for challenge rules; not accepted for other types.
  final pulumi.Input<String?>? challengeType,

  /// The conditions a request must all meet for the rule to match, each a JSON object usually written with jsonencode, such as jsonencode({ method = "equal", attribute = "ip", values = ["198.51.100.10"] }). An and or an or condition nests further conditions in values. A rule with no conditions matches every request. Up to 100 conditions, counting nested ones. Removing every condition from a rule replaces it, because Appwrite cannot clear a rule's conditions in place.
  final pulumi.Input<List<String>?>? conditions,

  /// The rule creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// A description of the rule, up to 1024 characters.
  final pulumi.Input<String?>? description,

  /// The challenge difficulty, from 1 (easiest) to 5 (hardest). Defaults to 3 for compute challenges; not accepted for password challenges or other types.
  final pulumi.Input<int?>? difficulty,

  /// Whether the rule is enforced. Defaults to true.
  final pulumi.Input<bool?>? enabled,

  /// The rate limit interval in seconds, from 1 to 86400. Required for rateLimit rules; not accepted for other types.
  final pulumi.Input<int?>? interval,

  /// What requests are counted by: ip counts per client IP, userId per signed-in user. A userId rule does not apply to requests without a signed-in user. Defaults to ip for rateLimit rules; not accepted for other types.
  final pulumi.Input<String?>? key,

  /// The number of matching requests allowed per interval, from 1 to 1000000. Required for rateLimit rules; not accepted for other types.
  final pulumi.Input<int?>? limit,

  /// Where a redirect rule sends matching requests, as a path or URL of up to 2048 characters. Required for redirect rules; not accepted for other types.
  final pulumi.Input<String?>? location,

  /// The largest burst a tokenBucket rule allows, in requests, from 1 to 1000000. Defaults to limit. Accepted only when strategy is tokenBucket.
  final pulumi.Input<int?>? maxBucketSize,

  /// The rule name, up to 128 characters.
  final pulumi.Input<String?>? name,

  /// The password a visitor enters to pass a password challenge, 8 to 256 characters. Stored in Terraform state; prefer password_wo, which is not. Appwrite keeps only a hash and never returns it, so a change made outside Terraform is not detected. A password challenge requires password or password_wo; not accepted for compute challenges or other types.
  final pulumi.Input<String?>? password,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The password a visitor enters to pass a password challenge, as a write-only argument. Read from the configuration during apply and never persisted. Change passwordWoVersion to apply a new value, since Terraform cannot detect a change in a value it does not store. Requires Terraform 1.11 or later.
  final pulumi.Input<String?>? passwordWo,

  /// Increment to apply a changed password_wo.
  final pulumi.Input<int?>? passwordWoVersion,

  /// The evaluation order, from -100000 to 100000. Rules with lower values are evaluated first, and the first rule that matches a request decides it. Defaults to 0.
  final pulumi.Input<int?>? priority,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The ID of the function or site the rule applies to. Required when resourceType is functions or sites, and not accepted for api.
  final pulumi.Input<String?>? resourceId,

  /// What the rule applies to: api, functions, sites. api covers the whole project API. Defaults to api.
  final pulumi.Input<String?>? resourceType,

  /// The HTTP status a redirect rule responds with, from 300 to 399. Required for redirect rules; not accepted for other types.
  final pulumi.Input<int?>? statusCode,

  /// How requests are counted: fixedWindow counts per interval, slidingWindow weights in the previous interval for smoother limiting, and tokenBucket refills continuously at limit per interval to allow short bursts. Defaults to fixedWindow for rateLimit rules; not accepted for other types. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? strategy,

  /// How long, in seconds, a visitor who passed the challenge is let through before being challenged again, from 900 to 86400. Defaults to 1800 for challenge rules; not accepted for other types.
  final pulumi.Input<int?>? ttl,

  /// What the rule does with a request it matches: bypass, challenge, deny, rateLimit, redirect. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? type,

  /// The rule last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,

  /// The rule ID. Generated when not set. Rule IDs are unique across Appwrite Cloud, not only within the project. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? wafRuleId,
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
      'interval': ?interval,
      'key': ?key,
      'limit': ?limit,
      'location': ?location,
      'maxBucketSize': ?maxBucketSize,
      'name': ?name,
      'password': ?password,
      'passwordWo': ?passwordWo,
      'passwordWoVersion': ?passwordWoVersion,
      'priority': ?priority,
      'projectId': ?projectId,
      'resourceId': ?resourceId,
      'resourceType': ?resourceType,
      'statusCode': ?statusCode,
      'strategy': ?strategy,
      'ttl': ?ttl,
      'type': ?type,
      'updatedAt': ?updatedAt,
      'wafRuleId': ?wafRuleId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attempts: pulumi.decodeOptionalInput(map['attempts'], pulumi.decodeInt),
      attemptsInterval: pulumi.decodeOptionalInput(
        map['attemptsInterval'],
        pulumi.decodeInt,
      ),
      challengeType: pulumi.decodeOptionalInput(
        map['challengeType'],
        pulumi.decodeString,
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      difficulty: pulumi.decodeOptionalInput(
        map['difficulty'],
        pulumi.decodeInt,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      interval: pulumi.decodeOptionalInput(map['interval'], pulumi.decodeInt),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      limit: pulumi.decodeOptionalInput(map['limit'], pulumi.decodeInt),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maxBucketSize: pulumi.decodeOptionalInput(
        map['maxBucketSize'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      passwordWo: pulumi.decodeOptionalInput(
        map['passwordWo'],
        pulumi.decodeString,
      ),
      passwordWoVersion: pulumi.decodeOptionalInput(
        map['passwordWoVersion'],
        pulumi.decodeInt,
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      statusCode: pulumi.decodeOptionalInput(
        map['statusCode'],
        pulumi.decodeInt,
      ),
      strategy: pulumi.decodeOptionalInput(
        map['strategy'],
        pulumi.decodeString,
      ),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeInt),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      wafRuleId: pulumi.decodeOptionalInput(
        map['wafRuleId'],
        pulumi.decodeString,
      ),
    );
  }
}
