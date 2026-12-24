// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_pack_compliance_framework_input.dart';

class const PolicyPackPolicyInput({
  /// JSON Schema (properties/required/type) for the policy's runtime config. Values are supplied per-policy via the PolicyGroup's policyPacks[].config map.
  final pulumi.Input<Map<String, dynamic>?>? configSchema,
  final pulumi.Input<String?>? description,
  final pulumi.Input<String?>? displayName,

  /// One of: advisory, mandatory, remediate, disabled.
  final pulumi.Input<String?>? enforcementLevel,

  /// Compliance framework this policy belongs to.
  final pulumi.Input<PolicyPackComplianceFrameworkInput?>? framework,
  final pulumi.Input<String?>? message,

  /// Unique policy name within the pack.
  required final pulumi.Input<String> name,

  /// Description of steps to remediate a violation.
  final pulumi.Input<String?>? remediationSteps,

  /// Severity level: low, medium, high, or critical.
  final pulumi.Input<String?>? severity,

  /// Tags associated with the policy.
  final pulumi.Input<List<String>?>? tags,

  /// URL with more information about the policy.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configSchema': ?configSchema,
      'description': ?description,
      'displayName': ?displayName,
      'enforcementLevel': ?enforcementLevel,
      'framework':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyPackComplianceFrameworkInput,
            Map<String, dynamic>
          >(framework, (value) => value.toMap()),
      'message': ?message,
      'name': name,
      'remediationSteps': ?remediationSteps,
      'severity': ?severity,
      'tags': ?tags,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configSchema: pulumi.decodeOptionalInput(
        map['configSchema'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      enforcementLevel: pulumi.decodeOptionalInput(
        map['enforcementLevel'],
        pulumi.decodeString,
      ),
      framework: pulumi.decodeOptionalObjectInput(
        map['framework'],
        PolicyPackComplianceFrameworkInput.fromMap,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      remediationSteps: pulumi.decodeOptionalInput(
        map['remediationSteps'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeOptionalInput(
        map['severity'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
