// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_security_policy_adaptive_protection_config.dart';
import 'get_security_policy_advanced_options_config.dart';
import 'get_security_policy_recaptcha_options_config.dart';
import 'get_security_policy_rule.dart';

/// Result data returned by getSecurityPolicy.
class const GetSecurityPolicyResult({
  final List<GetSecurityPolicyAdaptiveProtectionConfig>?
  adaptiveProtectionConfigs,
  final List<GetSecurityPolicyAdvancedOptionsConfig>? advancedOptionsConfigs,
  final String? deletionPolicy,
  final String? description,
  final Map<String, String>? effectiveLabels,
  final String? fingerprint,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? labelFingerprint,
  final Map<String, String>? labels,
  final String? name,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final List<GetSecurityPolicyRecaptchaOptionsConfig>? recaptchaOptionsConfigs,
  final List<GetSecurityPolicyRule>? rules,
  final String? selfLink,
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adaptiveProtectionConfigs': ?switch (adaptiveProtectionConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSecurityPolicyAdaptiveProtectionConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'advancedOptionsConfigs': ?switch (advancedOptionsConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSecurityPolicyAdvancedOptionsConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'effectiveLabels': ?effectiveLabels,
      'fingerprint': ?fingerprint,
      'id': ?id,
      'labelFingerprint': ?labelFingerprint,
      'labels': ?labels,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'recaptchaOptionsConfigs': ?switch (recaptchaOptionsConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSecurityPolicyRecaptchaOptionsConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'rules': ?switch (rules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSecurityPolicyRule, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'selfLink': ?selfLink,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adaptiveProtectionConfigs: pulumi.decodeOptional(
        map['adaptiveProtectionConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityPolicyAdaptiveProtectionConfig.fromMap,
        ),
      ),
      advancedOptionsConfigs: pulumi.decodeOptional(
        map['advancedOptionsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityPolicyAdvancedOptionsConfig.fromMap,
        ),
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      fingerprint: pulumi.decodeOptional(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labelFingerprint: pulumi.decodeOptional(
        map['labelFingerprint'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      recaptchaOptionsConfigs: pulumi.decodeOptional(
        map['recaptchaOptionsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityPolicyRecaptchaOptionsConfig.fromMap,
        ),
      ),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, GetSecurityPolicyRule.fromMap),
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
