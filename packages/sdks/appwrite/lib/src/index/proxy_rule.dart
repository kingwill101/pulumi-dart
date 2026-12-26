import 'package:pulumi/pulumi.dart' as pulumi;

import 'proxy_rule_args.dart';
import 'proxy_rule_state.dart';

class ProxyRule extends pulumi.CustomResource {
  /// The VCS branch that updates the rule automatically. Only for `site`, `function` and `smtp` rules. Changing this forces a new resource to be created.
  late final pulumi.Output<String?> branch;

  /// The rule creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The custom domain name. Changing this forces a new resource to be created.
  late final pulumi.Output<String> domain;

  /// Domain verification or certificate generation logs.
  late final pulumi.Output<String> logs;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The type of the resource named by `resourceId` on a `redirect` rule: `site` or `function`. Required for `redirect` rules and not used by any other type. Changing this forces a new resource to be created.
  late final pulumi.Output<String?> redirectResourceType;

  /// The HTTP status code a `redirect` rule responds with: 301, 302, 307 or 308. Required for `redirect` rules and not used by any other type. Changing this forces a new resource to be created.
  late final pulumi.Output<int?> redirectStatusCode;

  /// The absolute URL a `redirect` rule redirects to. Required for `redirect` rules and not used by any other type. Changing this forces a new resource to be created.
  late final pulumi.Output<String?> redirectUrl;

  /// The certificate auto-renewal timestamp in ISO 8601 format.
  late final pulumi.Output<String> renewAt;

  /// The ID of the site or function served by this rule, or for an `smtp` rule the function executed for incoming email. For a `redirect` rule, the site or function the rule is listed under, whose deletion also deletes the rule. Required for every type except `api`, which does not take it. Changing this forces a new resource to be created.
  late final pulumi.Output<String?> resourceId;

  /// The domain verification status.
  late final pulumi.Output<String> status;

  /// What the rule does: `site` or `function` serves that resource on the domain, `api` serves the Appwrite API, `redirect` redirects to `redirectUrl`, and `smtp` executes a function for each email the domain receives. `smtp` rules are available on Appwrite Cloud only. Changing this forces a new resource to be created.
  late final pulumi.Output<String> type;

  /// The rule last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [ProxyRule].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ProxyRule]. {@macro pulumi_index_proxy_rule_proxy_rule_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ProxyRule(
    String name, {
    ProxyRuleArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/proxyRule:ProxyRule',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.2',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    branch = registerOutput<String?>('branch');
    createdAt = registerOutput<String>('createdAt');
    domain = registerOutput<String>('domain');
    logs = registerOutput<String>('logs');
    projectId = registerOutput<String>('projectId');
    redirectResourceType = registerOutput<String?>('redirectResourceType');
    redirectStatusCode = registerOutput<int?>('redirectStatusCode');
    redirectUrl = registerOutput<String?>('redirectUrl');
    renewAt = registerOutput<String>('renewAt');
    resourceId = registerOutput<String?>('resourceId');
    status = registerOutput<String>('status');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [ProxyRule] resource's state with the given [name] and [id].
  static ProxyRule get(
    String name,
    pulumi.Input<String> id, {
    ProxyRuleState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return ProxyRule._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  ProxyRule._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/proxyRule:ProxyRule',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    branch = registerOutput<String?>('branch');
    createdAt = registerOutput<String>('createdAt');
    domain = registerOutput<String>('domain');
    logs = registerOutput<String>('logs');
    projectId = registerOutput<String>('projectId');
    redirectResourceType = registerOutput<String?>('redirectResourceType');
    redirectStatusCode = registerOutput<int?>('redirectStatusCode');
    redirectUrl = registerOutput<String?>('redirectUrl');
    renewAt = registerOutput<String>('renewAt');
    resourceId = registerOutput<String?>('resourceId');
    status = registerOutput<String>('status');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [ProxyRule] resource.
  ProxyRule.reference(String urn)
    : super(
        'appwrite:index/proxyRule:ProxyRule',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    branch = registerOutput<String?>('branch');
    createdAt = registerOutput<String>('createdAt');
    domain = registerOutput<String>('domain');
    logs = registerOutput<String>('logs');
    projectId = registerOutput<String>('projectId');
    redirectResourceType = registerOutput<String?>('redirectResourceType');
    redirectStatusCode = registerOutput<int?>('redirectStatusCode');
    redirectUrl = registerOutput<String?>('redirectUrl');
    renewAt = registerOutput<String>('renewAt');
    resourceId = registerOutput<String?>('resourceId');
    status = registerOutput<String>('status');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }
}
