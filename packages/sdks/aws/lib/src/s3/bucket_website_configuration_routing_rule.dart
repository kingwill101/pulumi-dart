// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_website_configuration_routing_rule_condition.dart';
import 'bucket_website_configuration_routing_rule_redirect.dart';

class const BucketWebsiteConfigurationRoutingRule({
  /// Configuration block for describing a condition that must be met for the specified redirect to apply. See below.
  final pulumi.Input<BucketWebsiteConfigurationRoutingRuleCondition?>?
  condition,

  /// Configuration block for redirect information. See below.
  required final pulumi.Input<BucketWebsiteConfigurationRoutingRuleRedirect>
  redirect,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          ?pulumi.Input.mapOptionalInputValue<
            BucketWebsiteConfigurationRoutingRuleCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'redirect':
          pulumi.Input.mapInputValue<
            BucketWebsiteConfigurationRoutingRuleRedirect,
            Map<String, dynamic>
          >(redirect, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalObjectInput(
        map['condition'],
        BucketWebsiteConfigurationRoutingRuleCondition.fromMap,
      ),
      redirect: pulumi.decodeObjectInput(
        map['redirect'],
        BucketWebsiteConfigurationRoutingRuleRedirect.fromMap,
      ),
    );
  }
}
