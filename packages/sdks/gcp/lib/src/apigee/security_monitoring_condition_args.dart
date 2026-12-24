// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_security_monitoring_condition_security_monitoring_condition_args_doc}
/// The set of arguments for SecurityMonitoringCondition.
/// {@endtemplate}
/// {@macro pulumi_apigee_security_monitoring_condition_security_monitoring_condition_args_doc}
class const SecurityMonitoringConditionArgs({
  /// Resource ID of the security monitoring condition.
  required final pulumi.Input<String> conditionId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A nested object resource.
  final pulumi.Input<Map<String, dynamic>?>? includeAllResources,

  /// The Apigee Organization associated with the Apigee Security Monitoring Condition,
  /// in the format `organizations/{{org_name}}`.
  required final pulumi.Input<String> orgId,

  /// ID of security profile of the security monitoring condition.
  required final pulumi.Input<String> profile,

  /// ID of security profile of the security monitoring condition.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditionId': conditionId,
      'deletionPolicy': ?deletionPolicy,
      'includeAllResources': ?includeAllResources,
      'orgId': orgId,
      'profile': profile,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionId: pulumi.decodeInput(map['conditionId'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      includeAllResources: pulumi.decodeOptionalInput(
        map['includeAllResources'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      orgId: pulumi.decodeInput(map['orgId'], pulumi.decodeString),
      profile: pulumi.decodeInput(map['profile'], pulumi.decodeString),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
