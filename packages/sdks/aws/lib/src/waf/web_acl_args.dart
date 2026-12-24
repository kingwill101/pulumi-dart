// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_default_action.dart';
import 'web_acl_logging_configuration.dart';
import 'web_acl_rule.dart';

/// {@template pulumi_waf_web_acl_web_acl_args_doc}
/// The set of arguments for WebAcl.
/// {@endtemplate}
/// {@macro pulumi_waf_web_acl_web_acl_args_doc}
class const WebAclArgs({
  /// Configuration block with action that you want AWS WAF to take when a request doesn't match the criteria in any of the rules that are associated with the web ACL. See `defaultAction` Block below for details.
  required final pulumi.Input<WebAclDefaultAction> defaultAction,

  /// Configuration block to enable WAF logging. See `loggingConfiguration` Block below for details.
  final pulumi.Input<WebAclLoggingConfiguration?>? loggingConfiguration,

  /// Name or description for the Amazon CloudWatch metric of this web ACL.
  required final pulumi.Input<String> metricName,

  /// Name or description of the web ACL.
  final pulumi.Input<String?>? name,

  /// Configuration blocks containing rules to associate with the web ACL and the settings for each rule. See `rules` Block below for details.
  final pulumi.Input<List<WebAclRule>?>? rules,

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultAction':
          pulumi.Input.mapInputValue<WebAclDefaultAction, Map<String, dynamic>>(
            defaultAction,
            (value) => value.toMap(),
          ),
      'loggingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclLoggingConfiguration,
            Map<String, dynamic>
          >(loggingConfiguration, (value) => value.toMap()),
      'metricName': metricName,
      'name': ?name,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebAclRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<WebAclRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultAction: pulumi.decodeObjectInput(
        map['defaultAction'],
        WebAclDefaultAction.fromMap,
      ),
      loggingConfiguration: pulumi.decodeOptionalObjectInput(
        map['loggingConfiguration'],
        WebAclLoggingConfiguration.fromMap,
      ),
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, WebAclRule.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
