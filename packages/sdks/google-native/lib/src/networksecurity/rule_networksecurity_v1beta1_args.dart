// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_basic_profile_networksecurity_v1beta1.dart';

/// {@template pulumi_networksecurity_v1beta1_rule_networksecurity_v1beta1_args_doc}
/// The set of arguments for Rule.
/// {@endtemplate}
/// {@macro pulumi_networksecurity_v1beta1_rule_networksecurity_v1beta1_args_doc}
class const RuleNetworksecurityV1beta1Args({
  /// Optional. CEL expression for matching on L7/application level criteria.
  final pulumi.Input<String?>? applicationMatcher,

  /// Profile which tells what the primitive action should be.
  required final pulumi.Input<RuleBasicProfileNetworksecurityV1beta1>
  basicProfile,

  /// Optional. Free-text description of the resource.
  final pulumi.Input<String?>? description,

  /// Whether the rule is enforced.
  required final pulumi.Input<bool> enabled,
  required final pulumi.Input<String> gatewaySecurityPolicyId,

  /// The ID to use for the rule, which will become the final component of the rule's resource name. This value should be 4-63 characters, and valid characters are /a-z-/.
  final pulumi.Input<String?>? gatewaySecurityPolicyRuleId,
  final pulumi.Input<String?>? location,

  /// Immutable. Name of the resource. ame is the full resource name so projects/{project}/locations/{location}/gatewaySecurityPolicies/{gateway_security_policy}/rules/{rule} rule should match the pattern: (^[a-z]([a-z0-9-]{0,61}[a-z0-9])?$).
  required final pulumi.Input<String> name,

  /// Priority of the rule. Lower number corresponds to higher precedence.
  required final pulumi.Input<int> priority,
  final pulumi.Input<String?>? project,

  /// CEL expression for matching on session criteria.
  required final pulumi.Input<String> sessionMatcher,

  /// Optional. Flag to enable TLS inspection of traffic matching on , can only be true if the parent GatewaySecurityPolicy references a TLSInspectionConfig.
  final pulumi.Input<bool?>? tlsInspectionEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationMatcher': ?applicationMatcher,
      'basicProfile':
          pulumi.Input.mapInputValue<
            RuleBasicProfileNetworksecurityV1beta1,
            String
          >(basicProfile, (value) => value.wireValue),
      'description': ?description,
      'enabled': enabled,
      'gatewaySecurityPolicyId': gatewaySecurityPolicyId,
      'gatewaySecurityPolicyRuleId': ?gatewaySecurityPolicyRuleId,
      'location': ?location,
      'name': name,
      'priority': priority,
      'project': ?project,
      'sessionMatcher': sessionMatcher,
      'tlsInspectionEnabled': ?tlsInspectionEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationMatcher: pulumi.decodeOptionalInput(
        map['applicationMatcher'],
        pulumi.decodeString,
      ),
      basicProfile: pulumi.decodeEnumInput(
        map['basicProfile'],
        RuleBasicProfileNetworksecurityV1beta1.fromValue,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      gatewaySecurityPolicyId: pulumi.decodeInput(
        map['gatewaySecurityPolicyId'],
        pulumi.decodeString,
      ),
      gatewaySecurityPolicyRuleId: pulumi.decodeOptionalInput(
        map['gatewaySecurityPolicyRuleId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      sessionMatcher: pulumi.decodeInput(
        map['sessionMatcher'],
        pulumi.decodeString,
      ),
      tlsInspectionEnabled: pulumi.decodeOptionalInput(
        map['tlsInspectionEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
