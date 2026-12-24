// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRule.
class const GetRuleNetworksecurityV1beta1Result({
  /// Optional. CEL expression for matching on L7/application level criteria.
  final String? applicationMatcher,

  /// Profile which tells what the primitive action should be.
  final String? basicProfile,

  /// Time when the rule was created.
  final String? createTime,

  /// Optional. Free-text description of the resource.
  final String? description,

  /// Whether the rule is enforced.
  final bool? enabled,

  /// Immutable. Name of the resource. ame is the full resource name so projects/{project}/locations/{location}/gatewaySecurityPolicies/{gateway_security_policy}/rules/{rule} rule should match the pattern: (^[a-z]([a-z0-9-]{0,61}[a-z0-9])?$).
  final String? name,

  /// Priority of the rule. Lower number corresponds to higher precedence.
  final int? priority,

  /// CEL expression for matching on session criteria.
  final String? sessionMatcher,

  /// Optional. Flag to enable TLS inspection of traffic matching on , can only be true if the parent GatewaySecurityPolicy references a TLSInspectionConfig.
  final bool? tlsInspectionEnabled,

  /// Time when the rule was updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationMatcher': ?applicationMatcher,
      'basicProfile': ?basicProfile,
      'createTime': ?createTime,
      'description': ?description,
      'enabled': ?enabled,
      'name': ?name,
      'priority': ?priority,
      'sessionMatcher': ?sessionMatcher,
      'tlsInspectionEnabled': ?tlsInspectionEnabled,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationMatcher: pulumi.decodeOptional(
        map['applicationMatcher'],
        pulumi.decodeString,
      ),
      basicProfile: pulumi.decodeOptional(
        map['basicProfile'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeInt),
      sessionMatcher: pulumi.decodeOptional(
        map['sessionMatcher'],
        pulumi.decodeString,
      ),
      tlsInspectionEnabled: pulumi.decodeOptional(
        map['tlsInspectionEnabled'],
        pulumi.decodeBool,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
