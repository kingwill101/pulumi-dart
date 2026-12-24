// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_association_config.dart';
import 'web_acl_captcha_config.dart';
import 'web_acl_challenge_config.dart';
import 'web_acl_custom_response_body.dart';
import 'web_acl_data_protection_config.dart';
import 'web_acl_default_action.dart';
import 'web_acl_monetization_config.dart';
import 'web_acl_rule.dart';
import 'web_acl_visibility_config.dart';

/// Input properties used for looking up and filtering WebAcl resources.
class const WebAclState({
  /// URL to use in SDK integrations with managed rule groups.
  final pulumi.Input<String?>? applicationIntegrationUrl,

  /// ARN of the WAF WebACL.
  final pulumi.Input<String?>? arn,

  /// Custom configurations for the associations between the web ACL and protected resources. See `associationConfig` below for details.
  final pulumi.Input<WebAclAssociationConfig?>? associationConfig,

  /// Web ACL capacity units (WCUs) currently being used by this web ACL.
  final pulumi.Input<int?>? capacity,

  /// Configuration for how AWS WAF handles CAPTCHA evaluations at the web ACL level (used by [AWS Bot Control](https://docs.aws.amazon.com/waf/latest/developerguide/aws-managed-rule-groups-bot.html)). See `captchaConfig` below for details.
  final pulumi.Input<WebAclCaptchaConfig?>? captchaConfig,

  /// Configuration for how AWS WAF handles Challenge evaluations at the web ACL level (used by [AWS Bot Control](https://docs.aws.amazon.com/waf/latest/developerguide/aws-managed-rule-groups-bot.html)). See `challengeConfig` below for details.
  final pulumi.Input<WebAclChallengeConfig?>? challengeConfig,

  /// Custom response bodies that can be referenced by `customResponse` actions. See `customResponseBody` below for details.
  final pulumi.Input<List<WebAclCustomResponseBody>?>? customResponseBodies,

  /// Data protection to apply to the web request data for the web ACL. This is a web ACL level data protection option. See `dataProtectionConfig` below for details.
  final pulumi.Input<WebAclDataProtectionConfig?>? dataProtectionConfig,

  /// Action to perform if none of the `rules` contained in the WebACL match. See `defaultAction` below for details.
  final pulumi.Input<WebAclDefaultAction?>? defaultAction,

  /// Friendly description of the WebACL.
  final pulumi.Input<String?>? description,
  final pulumi.Input<String?>? lockToken,

  /// Monetization configuration for the web ACL. Provide this when any rule in the web ACL uses the `monetize` action. See `monetizationConfig` below for details.
  final pulumi.Input<WebAclMonetizationConfig?>? monetizationConfig,

  /// Friendly name of the WebACL. If omitted, the provider will assign a random, unique name. Conflicts with `namePrefix`.
  final pulumi.Input<String?>? name,

  /// Creates a unique name beginning with the specified prefix. Conflicts with `name`.
  final pulumi.Input<String?>? namePrefix,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Raw JSON string to allow more than three nested statements. Conflicts with `rule` attribute. This is for advanced use cases where more than 3 levels of nested statements are required. **There is no drift detection at this time**. If you use this attribute instead of `rule`, you will be foregoing drift detection. Additionally, importing an existing web ACL into a configuration with `ruleJson` set will result in a one time in-place update as the remote rule configuration is initially written to the `rule` attribute. See the AWS [documentation](https://docs.aws.amazon.com/waf/latest/APIReference/API_CreateWebACL.html) for the JSON structure.
  final pulumi.Input<String?>? ruleJson,

  /// **`rule` blocks in this resource have several known limitations.** Consider using `aws.wafv2.WebAclRule` to manage rules as separate resources instead. Rule blocks used to identify the web requests that you want to `allow`, `block`, or `count`. See `rule` below for details.
  final pulumi.Input<List<WebAclRule>?>? rules,

  /// Scope of the web ACL, either an AWS CloudFront distribution or a regional application. Valid values are `CLOUDFRONT` or `REGIONAL`. To work with CloudFront, you must also specify the region `us-east-1` (N. Virginia) on the AWS provider.
  final pulumi.Input<String?>? scope,

  /// Map of key-value pairs to associate with the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Domains that AWS WAF should accept in a web request token. This enables the use of tokens across multiple protected websites. When AWS WAF provides a token, it uses the domain of the AWS resource that the web ACL is protecting. If you don't specify a list of token domains, AWS WAF accepts tokens only for the domain of the protected resource. With a token domain list, AWS WAF accepts the resource's host domain plus all domains in the token domain list, including their prefixed subdomains.
  final pulumi.Input<List<String>?>? tokenDomains,

  /// Amazon CloudWatch metrics and web request sample collection configuration. See `visibilityConfig` below for details.
  final pulumi.Input<WebAclVisibilityConfig?>? visibilityConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationIntegrationUrl': ?applicationIntegrationUrl,
      'arn': ?arn,
      'associationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclAssociationConfig,
            Map<String, dynamic>
          >(associationConfig, (value) => value.toMap()),
      'capacity': ?capacity,
      'captchaConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclCaptchaConfig,
            Map<String, dynamic>
          >(captchaConfig, (value) => value.toMap()),
      'challengeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclChallengeConfig,
            Map<String, dynamic>
          >(challengeConfig, (value) => value.toMap()),
      'customResponseBodies':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebAclCustomResponseBody>,
            List<Map<String, dynamic>>
          >(
            customResponseBodies,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclCustomResponseBody,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataProtectionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclDataProtectionConfig,
            Map<String, dynamic>
          >(dataProtectionConfig, (value) => value.toMap()),
      'defaultAction':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclDefaultAction,
            Map<String, dynamic>
          >(defaultAction, (value) => value.toMap()),
      'description': ?description,
      'lockToken': ?lockToken,
      'monetizationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclMonetizationConfig,
            Map<String, dynamic>
          >(monetizationConfig, (value) => value.toMap()),
      'name': ?name,
      'namePrefix': ?namePrefix,
      'region': ?region,
      'ruleJson': ?ruleJson,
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
      'scope': ?scope,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'tokenDomains': ?tokenDomains,
      'visibilityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclVisibilityConfig,
            Map<String, dynamic>
          >(visibilityConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationIntegrationUrl: pulumi.decodeOptionalInput(
        map['applicationIntegrationUrl'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      associationConfig: pulumi.decodeOptionalObjectInput(
        map['associationConfig'],
        WebAclAssociationConfig.fromMap,
      ),
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      captchaConfig: pulumi.decodeOptionalObjectInput(
        map['captchaConfig'],
        WebAclCaptchaConfig.fromMap,
      ),
      challengeConfig: pulumi.decodeOptionalObjectInput(
        map['challengeConfig'],
        WebAclChallengeConfig.fromMap,
      ),
      customResponseBodies: pulumi.decodeOptionalInput(
        map['customResponseBodies'],
        (value) =>
            pulumi.decodeObjectList(value, WebAclCustomResponseBody.fromMap),
      ),
      dataProtectionConfig: pulumi.decodeOptionalObjectInput(
        map['dataProtectionConfig'],
        WebAclDataProtectionConfig.fromMap,
      ),
      defaultAction: pulumi.decodeOptionalObjectInput(
        map['defaultAction'],
        WebAclDefaultAction.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      lockToken: pulumi.decodeOptionalInput(
        map['lockToken'],
        pulumi.decodeString,
      ),
      monetizationConfig: pulumi.decodeOptionalObjectInput(
        map['monetizationConfig'],
        WebAclMonetizationConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      ruleJson: pulumi.decodeOptionalInput(
        map['ruleJson'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, WebAclRule.fromMap),
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tokenDomains: pulumi.decodeOptionalInput(
        map['tokenDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      visibilityConfig: pulumi.decodeOptionalObjectInput(
        map['visibilityConfig'],
        WebAclVisibilityConfig.fromMap,
      ),
    );
  }
}
