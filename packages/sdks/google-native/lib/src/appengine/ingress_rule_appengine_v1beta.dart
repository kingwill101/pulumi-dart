import 'package:pulumi/pulumi.dart' as pulumi;

import 'ingress_rule_appengine_v1beta_args.dart';

/// Creates a firewall rule for the application.
/// Auto-naming is currently not supported for this resource.
class IngressRuleAppengineV1beta extends pulumi.CustomResource {
  /// The action to take on matched requests.
  late final pulumi.Output<String> action;
  late final pulumi.Output<String> appId;

  /// An optional string description of this rule. This field has a maximum length of 400 characters.
  late final pulumi.Output<String> description;

  /// A positive integer between 1, Int32.MaxValue-1 that defines the order of rule evaluation. Rules with the lowest priority are evaluated first.A default rule at priority Int32.MaxValue matches all IPv4 and IPv6 traffic when no previous rule matches. Only the action of this rule can be modified by the user.
  late final pulumi.Output<int> priority;

  /// IP address or range, defined using CIDR notation, of requests that this rule applies to. You can use the wildcard character "*" to match all IPs equivalent to "0/0" and "::/0" together. Examples: 192.168.1.1 or 192.168.0.0/16 or 2001:db8::/32 or 2001:0db8:0000:0042:0000:8a2e:0370:7334. Truncation will be silently performed on addresses which are not properly truncated. For example, 1.2.3.4/24 is accepted as the same address as 1.2.3.0/24. Similarly, for IPv6, 2001:db8::1/32 is accepted as the same address as 2001:db8::/32.
  late final pulumi.Output<String> sourceRange;

  /// Creates a new [IngressRuleAppengineV1beta].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [IngressRuleAppengineV1beta]. {@macro pulumi_appengine_v1beta_ingress_rule_appengine_v1beta_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  IngressRuleAppengineV1beta(
    String name, {
    IngressRuleAppengineV1betaArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:appengine/v1beta:IngressRule',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['appId'],
         ).merge(options),
       ) {
    action = registerOutput<String>('action');
    appId = registerOutput<String>('appId');
    description = registerOutput<String>('description');
    priority = registerOutput<int>('priority');
    sourceRange = registerOutput<String>('sourceRange');
  }

  /// Creates a typed reference to an existing [IngressRuleAppengineV1beta] resource.
  IngressRuleAppengineV1beta.reference(String urn)
    : super(
        'google-native:appengine/v1beta:IngressRule',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    action = registerOutput<String>('action');
    appId = registerOutput<String>('appId');
    description = registerOutput<String>('description');
    priority = registerOutput<int>('priority');
    sourceRange = registerOutput<String>('sourceRange');
  }
}
