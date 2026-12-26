import 'package:pulumi/pulumi.dart' as pulumi;

import 'waf_rule_args.dart';
import 'waf_rule_state.dart';

class WafRule extends pulumi.CustomResource {
  /// How many wrong passwords one visitor, counted by IP, may enter per attemptsInterval before having to wait, from 1 to 100. Defaults to 10 for password challenges; not accepted for compute challenges or other types.
  late final pulumi.Output<int> attempts;

  /// The window, in seconds, over which attempts are counted, from 60 to 86400. Defaults to 300 for password challenges; not accepted for compute challenges or other types.
  late final pulumi.Output<int> attemptsInterval;

  /// The challenge a matching visitor must pass: compute, a proof-of-work challenge, or password, a password the visitor enters. Password challenges apply to functions and sites only, not to the project API. Defaults to compute for challenge rules; not accepted for other types.
  late final pulumi.Output<String> challengeType;

  /// The conditions a request must all meet for the rule to match, each a JSON object usually written with jsonencode, such as jsonencode({ method = "equal", attribute = "ip", values = ["198.51.100.10"] }). An and or an or condition nests further conditions in values. A rule with no conditions matches every request. Up to 100 conditions, counting nested ones. Removing every condition from a rule replaces it, because Appwrite cannot clear a rule's conditions in place.
  late final pulumi.Output<List<String>?> conditions;

  /// The rule creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// A description of the rule, up to 1024 characters.
  late final pulumi.Output<String?> description;

  /// The challenge difficulty, from 1 (easiest) to 5 (hardest). Defaults to 3 for compute challenges; not accepted for password challenges or other types.
  late final pulumi.Output<int> difficulty;

  /// Whether the rule is enforced. Defaults to true.
  late final pulumi.Output<bool> enabled;

  /// The rate limit interval in seconds, from 1 to 86400. Required for rateLimit rules; not accepted for other types.
  late final pulumi.Output<int?> interval;

  /// What requests are counted by: ip counts per client IP, userId per signed-in user. A userId rule does not apply to requests without a signed-in user. Defaults to ip for rateLimit rules; not accepted for other types.
  late final pulumi.Output<String> key;

  /// The number of matching requests allowed per interval, from 1 to 1000000. Required for rateLimit rules; not accepted for other types.
  late final pulumi.Output<int?> limit;

  /// Where a redirect rule sends matching requests, as a path or URL of up to 2048 characters. Required for redirect rules; not accepted for other types.
  late final pulumi.Output<String?> location;

  /// The largest burst a tokenBucket rule allows, in requests, from 1 to 1000000. Defaults to limit. Accepted only when strategy is tokenBucket.
  late final pulumi.Output<int> maxBucketSize;

  /// The rule name, up to 128 characters.
  late final pulumi.Output<String> name;

  /// The password a visitor enters to pass a password challenge, 8 to 256 characters. Stored in Terraform state; prefer password_wo, which is not. Appwrite keeps only a hash and never returns it, so a change made outside Terraform is not detected. A password challenge requires password or password_wo; not accepted for compute challenges or other types.
  late final pulumi.Output<String?> password;

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The password a visitor enters to pass a password challenge, as a write-only argument. Read from the configuration during apply and never persisted. Change passwordWoVersion to apply a new value, since Terraform cannot detect a change in a value it does not store. Requires Terraform 1.11 or later.
  late final pulumi.Output<String?> passwordWo;

  /// Increment to apply a changed password_wo.
  late final pulumi.Output<int?> passwordWoVersion;

  /// The evaluation order, from -100000 to 100000. Rules with lower values are evaluated first, and the first rule that matches a request decides it. Defaults to 0.
  late final pulumi.Output<int> priority;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The ID of the function or site the rule applies to. Required when resourceType is functions or sites, and not accepted for api.
  late final pulumi.Output<String?> resourceId;

  /// What the rule applies to: api, functions, sites. api covers the whole project API. Defaults to api.
  late final pulumi.Output<String> resourceType;

  /// The HTTP status a redirect rule responds with, from 300 to 399. Required for redirect rules; not accepted for other types.
  late final pulumi.Output<int?> statusCode;

  /// How requests are counted: fixedWindow counts per interval, slidingWindow weights in the previous interval for smoother limiting, and tokenBucket refills continuously at limit per interval to allow short bursts. Defaults to fixedWindow for rateLimit rules; not accepted for other types. Changing this forces a new resource to be created.
  late final pulumi.Output<String> strategy;

  /// How long, in seconds, a visitor who passed the challenge is let through before being challenged again, from 900 to 86400. Defaults to 1800 for challenge rules; not accepted for other types.
  late final pulumi.Output<int> ttl;

  /// What the rule does with a request it matches: bypass, challenge, deny, rateLimit, redirect. Changing this forces a new resource to be created.
  late final pulumi.Output<String> type;

  /// The rule last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// The rule ID. Generated when not set. Rule IDs are unique across Appwrite Cloud, not only within the project. Changing this forces a new resource to be created.
  late final pulumi.Output<String> wafRuleId;

  /// Creates a new [WafRule].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [WafRule]. {@macro pulumi_index_waf_rule_waf_rule_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  WafRule(
    String name, {
    WafRuleArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/wafRule:WafRule',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.2',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
         additionalSecretOutputs: const ['password', 'passwordWo'],
       ) {
    attempts = registerOutput<int>('attempts');
    attemptsInterval = registerOutput<int>('attemptsInterval');
    challengeType = registerOutput<String>('challengeType');
    conditions = registerOutput<List<String>?>(
      'conditions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    createdAt = registerOutput<String>('createdAt');
    description = registerOutput<String?>('description');
    difficulty = registerOutput<int>('difficulty');
    enabled = registerOutput<bool>('enabled');
    interval = registerOutput<int?>('interval');
    key = registerOutput<String>('key');
    limit = registerOutput<int?>('limit');
    location = registerOutput<String?>('location');
    maxBucketSize = registerOutput<int>('maxBucketSize');
    this.name = registerOutput<String>('name');
    password = registerOutput<String?>('password', isSecret: true);
    passwordWo = registerOutput<String?>('passwordWo', isSecret: true);
    passwordWoVersion = registerOutput<int?>('passwordWoVersion');
    priority = registerOutput<int>('priority');
    projectId = registerOutput<String>('projectId');
    resourceId = registerOutput<String?>('resourceId');
    resourceType = registerOutput<String>('resourceType');
    statusCode = registerOutput<int?>('statusCode');
    strategy = registerOutput<String>('strategy');
    ttl = registerOutput<int>('ttl');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
    wafRuleId = registerOutput<String>('wafRuleId');
  }

  /// Gets an existing [WafRule] resource's state with the given [name] and [id].
  static WafRule get(
    String name,
    pulumi.Input<String> id, {
    WafRuleState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return WafRule._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  WafRule._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/wafRule:WafRule',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    attempts = registerOutput<int>('attempts');
    attemptsInterval = registerOutput<int>('attemptsInterval');
    challengeType = registerOutput<String>('challengeType');
    conditions = registerOutput<List<String>?>(
      'conditions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    createdAt = registerOutput<String>('createdAt');
    description = registerOutput<String?>('description');
    difficulty = registerOutput<int>('difficulty');
    enabled = registerOutput<bool>('enabled');
    interval = registerOutput<int?>('interval');
    key = registerOutput<String>('key');
    limit = registerOutput<int?>('limit');
    location = registerOutput<String?>('location');
    maxBucketSize = registerOutput<int>('maxBucketSize');
    this.name = registerOutput<String>('name');
    password = registerOutput<String?>('password', isSecret: true);
    passwordWo = registerOutput<String?>('passwordWo', isSecret: true);
    passwordWoVersion = registerOutput<int?>('passwordWoVersion');
    priority = registerOutput<int>('priority');
    projectId = registerOutput<String>('projectId');
    resourceId = registerOutput<String?>('resourceId');
    resourceType = registerOutput<String>('resourceType');
    statusCode = registerOutput<int?>('statusCode');
    strategy = registerOutput<String>('strategy');
    ttl = registerOutput<int>('ttl');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
    wafRuleId = registerOutput<String>('wafRuleId');
  }

  /// Creates a typed reference to an existing [WafRule] resource.
  WafRule.reference(String urn)
    : super(
        'appwrite:index/wafRule:WafRule',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const ['password', 'passwordWo'],
        isResourceReference: true,
      ) {
    attempts = registerOutput<int>('attempts');
    attemptsInterval = registerOutput<int>('attemptsInterval');
    challengeType = registerOutput<String>('challengeType');
    conditions = registerOutput<List<String>?>(
      'conditions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    createdAt = registerOutput<String>('createdAt');
    description = registerOutput<String?>('description');
    difficulty = registerOutput<int>('difficulty');
    enabled = registerOutput<bool>('enabled');
    interval = registerOutput<int?>('interval');
    key = registerOutput<String>('key');
    limit = registerOutput<int?>('limit');
    location = registerOutput<String?>('location');
    maxBucketSize = registerOutput<int>('maxBucketSize');
    name = registerOutput<String>('name');
    password = registerOutput<String?>('password', isSecret: true);
    passwordWo = registerOutput<String?>('passwordWo', isSecret: true);
    passwordWoVersion = registerOutput<int?>('passwordWoVersion');
    priority = registerOutput<int>('priority');
    projectId = registerOutput<String>('projectId');
    resourceId = registerOutput<String?>('resourceId');
    resourceType = registerOutput<String>('resourceType');
    statusCode = registerOutput<int?>('statusCode');
    strategy = registerOutput<String>('strategy');
    ttl = registerOutput<int>('ttl');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
    wafRuleId = registerOutput<String>('wafRuleId');
  }
}
