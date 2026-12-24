// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_region_security_policy_advanced_options_config.dart';
import 'get_region_security_policy_ddos_protection_config.dart';
import 'get_region_security_policy_rule.dart';
import 'get_region_security_policy_user_defined_field.dart';

/// Result data returned by getRegionSecurityPolicy.
class const GetRegionSecurityPolicyResult({
  final List<GetRegionSecurityPolicyAdvancedOptionsConfig>?
  advancedOptionsConfigs,
  final List<GetRegionSecurityPolicyDdosProtectionConfig>?
  ddosProtectionConfigs,
  final String? deletionPolicy,
  final String? description,
  final String? fingerprint,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? policyId,
  final String? project,
  final String? region,
  final List<GetRegionSecurityPolicyRule>? rules,
  final String? selfLink,
  final String? selfLinkWithPolicyId,
  final String? type,
  final List<GetRegionSecurityPolicyUserDefinedField>? userDefinedFields,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedOptionsConfigs': ?switch (advancedOptionsConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionSecurityPolicyAdvancedOptionsConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ddosProtectionConfigs': ?switch (ddosProtectionConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionSecurityPolicyDdosProtectionConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'fingerprint': ?fingerprint,
      'id': ?id,
      'name': ?name,
      'policyId': ?policyId,
      'project': ?project,
      'region': ?region,
      'rules': ?switch (rules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionSecurityPolicyRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'selfLink': ?selfLink,
      'selfLinkWithPolicyId': ?selfLinkWithPolicyId,
      'type': ?type,
      'userDefinedFields': ?switch (userDefinedFields) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionSecurityPolicyUserDefinedField,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedOptionsConfigs: pulumi.decodeOptional(
        map['advancedOptionsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionSecurityPolicyAdvancedOptionsConfig.fromMap,
        ),
      ),
      ddosProtectionConfigs: pulumi.decodeOptional(
        map['ddosProtectionConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionSecurityPolicyDdosProtectionConfig.fromMap,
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
      fingerprint: pulumi.decodeOptional(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      policyId: pulumi.decodeOptional(map['policyId'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, GetRegionSecurityPolicyRule.fromMap),
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      selfLinkWithPolicyId: pulumi.decodeOptional(
        map['selfLinkWithPolicyId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      userDefinedFields: pulumi.decodeOptional(
        map['userDefinedFields'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionSecurityPolicyUserDefinedField.fromMap,
        ),
      ),
    );
  }
}
