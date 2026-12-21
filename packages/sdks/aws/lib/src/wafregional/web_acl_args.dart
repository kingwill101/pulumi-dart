// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'web_acl_default_action.dart';
import 'web_acl_logging_configuration.dart';
import 'web_acl_rule.dart';

/// {@template pulumi_wafregional_web_acl_web_acl_args_doc}
/// The set of arguments for WebAcl.
/// {@endtemplate}
/// {@macro pulumi_wafregional_web_acl_web_acl_args_doc}
class WebAclArgs {
  /// Action that you want AWS WAF Regional to take when a request doesn't match the criteria in any of the rules that are associated with the web ACL. See `defaultAction` Block below for details.
  final pulumi.Input<WebAclDefaultAction> defaultAction;
  /// Configuration block to enable WAF logging. See `loggingConfiguration` Block below for details.
  final pulumi.Input<WebAclLoggingConfiguration?>? loggingConfiguration;
  /// Name or description for the Amazon CloudWatch metric of this web ACL.
  final pulumi.Input<String> metricName;
  /// Name or description of the web ACL.
  final pulumi.Input<String?>? name;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region;
  /// Set of configuration blocks containing rules for the web ACL. See `rule` Block below for details.
  final pulumi.Input<List<WebAclRule>?>? rules;
  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [WebAclArgs].
  /// [defaultAction] Action that you want AWS WAF Regional to take when a request doesn't match the criteria in any of the rules that are associated with the web ACL. See `defaultAction` Block below for details.
  /// [loggingConfiguration] Configuration block to enable WAF logging. See `loggingConfiguration` Block below for details.
  /// [metricName] Name or description for the Amazon CloudWatch metric of this web ACL.
  /// [name] Name or description of the web ACL.
  /// [region] Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  /// [rules] Set of configuration blocks containing rules for the web ACL. See `rule` Block below for details.
  /// [tags] Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  const WebAclArgs({
    required this.defaultAction,
    this.loggingConfiguration,
    required this.metricName,
    this.name,
    this.region,
    this.rules,
    this.tags,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultAction': pulumi.Input.mapInputValue<WebAclDefaultAction, Map<String, dynamic>>(defaultAction, (value) => value.toMap()),
      'loggingConfiguration': ?pulumi.Input.mapOptionalInputValue<WebAclLoggingConfiguration, Map<String, dynamic>>(loggingConfiguration, (value) => value.toMap()),
      'metricName': metricName,
      'name': ?name,
      'region': ?region,
      'rules': ?pulumi.Input.mapOptionalInputValue<List<WebAclRule>, List<Map<String, dynamic>>>(rules, (value) => pulumi.Input.encodeList<WebAclRule, Map<String, dynamic>>(value, (value) => value.toMap())),
      'tags': ?tags,
    };
  }

  factory WebAclArgs.fromMap(Map<String, dynamic> map) {
    return WebAclArgs(
      defaultAction: pulumi.Input.fromValue(WebAclDefaultAction.fromMap((map['defaultAction']! as Map).cast<String, dynamic>())),
      loggingConfiguration: (() { final guardedValue = map['loggingConfiguration']; if (guardedValue == null) return null; return pulumi.Input.fromValue(WebAclLoggingConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      metricName: pulumi.Input.fromValue(map['metricName'] as String),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      rules: (() { final guardedValue = map['rules']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<WebAclRule>(guardedValue, (value) => WebAclRule.fromMap((value as Map).cast<String, dynamic>()))); })(),
      tags: (() { final guardedValue = map['tags']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
    );
  }
}
