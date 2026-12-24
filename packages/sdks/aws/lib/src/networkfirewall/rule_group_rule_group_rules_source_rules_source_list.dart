// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleGroupRuleGroupRulesSourceRulesSourceList({
  /// Action to apply to domains in the target list. Valid values: `ALLOWLIST`, `DENYLIST`, `REJECTLIST`, `ALERTLIST`.
  required final pulumi.Input<String> generatedRulesType,

  /// Set of types of domain specifications that are provided in the `targets` argument. Valid values: `AWS_ROUTE_53_RESOLVED_DOMAIN`, `HTTP_HOST`, `TLS_SNI`. `AWS_ROUTE_53_RESOLVED_DOMAIN` takes effect only when the firewall policy that uses the rule group configures `route53ResolvedIpValidation`. For more information, see [Route 53 resolved IP validation rules](https://docs.aws.amazon.com/network-firewall/latest/developerguide/route53-resolved-ip-validation-rules.html) in the AWS Network Firewall Developer Guide.
  required final pulumi.Input<List<String>> targetTypes,

  /// Set of domains that you want to inspect for in your traffic flows.
  required final pulumi.Input<List<String>> targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'generatedRulesType': generatedRulesType,
      'targetTypes': targetTypes,
      'targets': targets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      generatedRulesType: pulumi.decodeInput(
        map['generatedRulesType'],
        pulumi.decodeString,
      ),
      targetTypes: pulumi.decodeInput(
        map['targetTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targets: pulumi.decodeInput(
        map['targets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
