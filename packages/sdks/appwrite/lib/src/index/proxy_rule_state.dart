import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ProxyRule resources.
class const ProxyRuleState({
  /// The VCS branch that updates the rule automatically. Only for `site`, `function` and `smtp` rules. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? branch,

  /// The rule creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The custom domain name. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? domain,

  /// Domain verification or certificate generation logs.
  final pulumi.Input<String?>? logs,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The type of the resource named by `resourceId` on a `redirect` rule: `site` or `function`. Required for `redirect` rules and not used by any other type. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? redirectResourceType,

  /// The HTTP status code a `redirect` rule responds with: 301, 302, 307 or 308. Required for `redirect` rules and not used by any other type. Changing this forces a new resource to be created.
  final pulumi.Input<int?>? redirectStatusCode,

  /// The absolute URL a `redirect` rule redirects to. Required for `redirect` rules and not used by any other type. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? redirectUrl,

  /// The certificate auto-renewal timestamp in ISO 8601 format.
  final pulumi.Input<String?>? renewAt,

  /// The ID of the site or function served by this rule, or for an `smtp` rule the function executed for incoming email. For a `redirect` rule, the site or function the rule is listed under, whose deletion also deletes the rule. Required for every type except `api`, which does not take it. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceId,

  /// The domain verification status.
  final pulumi.Input<String?>? status,

  /// What the rule does: `site` or `function` serves that resource on the domain, `api` serves the Appwrite API, `redirect` redirects to `redirectUrl`, and `smtp` executes a function for each email the domain receives. `smtp` rules are available on Appwrite Cloud only. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? type,

  /// The rule last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branch': ?branch,
      'createdAt': ?createdAt,
      'domain': ?domain,
      'logs': ?logs,
      'projectId': ?projectId,
      'redirectResourceType': ?redirectResourceType,
      'redirectStatusCode': ?redirectStatusCode,
      'redirectUrl': ?redirectUrl,
      'renewAt': ?renewAt,
      'resourceId': ?resourceId,
      'status': ?status,
      'type': ?type,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branch: pulumi.decodeOptionalInput(map['branch'], pulumi.decodeString),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      logs: pulumi.decodeOptionalInput(map['logs'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      redirectResourceType: pulumi.decodeOptionalInput(
        map['redirectResourceType'],
        pulumi.decodeString,
      ),
      redirectStatusCode: pulumi.decodeOptionalInput(
        map['redirectStatusCode'],
        pulumi.decodeInt,
      ),
      redirectUrl: pulumi.decodeOptionalInput(
        map['redirectUrl'],
        pulumi.decodeString,
      ),
      renewAt: pulumi.decodeOptionalInput(map['renewAt'], pulumi.decodeString),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
