// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_website_configuration_v2_routing_rule_condition.dart';
import 'bucket_website_configuration_v2_routing_rule_redirect.dart';

class const BucketWebsiteConfigurationV2RoutingRule({
  /// Configuration block for describing a condition that must be met for the specified redirect to apply. See below.
  final pulumi.Input<BucketWebsiteConfigurationV2RoutingRuleCondition?>?
  condition,

  /// Configuration block for redirect information. See below.
  required final pulumi.Input<BucketWebsiteConfigurationV2RoutingRuleRedirect>
  redirect,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          ?pulumi.Input.mapOptionalInputValue<
            BucketWebsiteConfigurationV2RoutingRuleCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'redirect':
          pulumi.Input.mapInputValue<
            BucketWebsiteConfigurationV2RoutingRuleRedirect,
            Map<String, dynamic>
          >(redirect, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalObjectInput(
        map['condition'],
        BucketWebsiteConfigurationV2RoutingRuleCondition.fromMap,
      ),
      redirect: pulumi.decodeObjectInput(
        map['redirect'],
        BucketWebsiteConfigurationV2RoutingRuleRedirect.fromMap,
      ),
    );
  }
}
