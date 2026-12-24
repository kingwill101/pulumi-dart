// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering GatewaySecurityPolicyRule resources.
class const GatewaySecurityPolicyRuleState({
  /// CEL expression for matching on L7/application level criteria.
  final pulumi.Input<String?>? applicationMatcher,

  /// Profile which tells what the primitive action should be. Possible values are: * ALLOW * DENY.
  /// Possible values are: `BASIC_PROFILE_UNSPECIFIED`, `ALLOW`, `DENY`.
  final pulumi.Input<String?>? basicProfile,

  /// The timestamp when the resource was created.
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and up to nine fractional digits.
  /// Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z"
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Free-text description of the resource.
  final pulumi.Input<String?>? description,

  /// Whether the rule is enforced.
  final pulumi.Input<bool?>? enabled,

  /// The name of the gatewat security policy this rule belongs to.
  final pulumi.Input<String?>? gatewaySecurityPolicy,

  /// The location of the gateway security policy.
  final pulumi.Input<String?>? location,

  /// Name of the resource. ame is the full resource name so projects/{project}/locations/{location}/gatewaySecurityPolicies/{gateway_security_policy}/rules/{rule}
  /// rule should match the pattern: (^a-z?$).
  final pulumi.Input<String?>? name,

  /// Priority of the rule. Lower number corresponds to higher precedence.
  final pulumi.Input<int?>? priority,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Server-defined URL of this resource.
  final pulumi.Input<String?>? selfLink,

  /// CEL expression for matching on session criteria.
  final pulumi.Input<String?>? sessionMatcher,

  /// Flag to enable TLS inspection of traffic matching on. Can only be true if the
  /// parent GatewaySecurityPolicy references a TLSInspectionConfig.
  final pulumi.Input<bool?>? tlsInspectionEnabled,

  /// The timestamp when the resource was updated.
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and up to nine fractional digits.
  /// Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationMatcher': ?applicationMatcher,
      'basicProfile': ?basicProfile,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'enabled': ?enabled,
      'gatewaySecurityPolicy': ?gatewaySecurityPolicy,
      'location': ?location,
      'name': ?name,
      'priority': ?priority,
      'project': ?project,
      'selfLink': ?selfLink,
      'sessionMatcher': ?sessionMatcher,
      'tlsInspectionEnabled': ?tlsInspectionEnabled,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationMatcher: pulumi.decodeOptionalInput(
        map['applicationMatcher'],
        pulumi.decodeString,
      ),
      basicProfile: pulumi.decodeOptionalInput(
        map['basicProfile'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      gatewaySecurityPolicy: pulumi.decodeOptionalInput(
        map['gatewaySecurityPolicy'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      sessionMatcher: pulumi.decodeOptionalInput(
        map['sessionMatcher'],
        pulumi.decodeString,
      ),
      tlsInspectionEnabled: pulumi.decodeOptionalInput(
        map['tlsInspectionEnabled'],
        pulumi.decodeBool,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
