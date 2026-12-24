// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SecurityMonitoringCondition resources.
class const SecurityMonitoringConditionState({
  /// Resource ID of the security monitoring condition.
  final pulumi.Input<String?>? conditionId,

  /// The timestamp at which this profile was created.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A nested object resource.
  final pulumi.Input<Map<String, dynamic>?>? includeAllResources,

  /// Name of the security monitoring condition resource,
  /// in the format `organizations/{{org_name}}/securityMonitoringConditions/{{condition_id}}`.
  final pulumi.Input<String?>? name,

  /// The Apigee Organization associated with the Apigee Security Monitoring Condition,
  /// in the format `organizations/{{org_name}}`.
  final pulumi.Input<String?>? orgId,

  /// ID of security profile of the security monitoring condition.
  final pulumi.Input<String?>? profile,

  /// ID of security profile of the security monitoring condition.
  final pulumi.Input<String?>? scope,

  /// Total number of deployed resources within scope.
  final pulumi.Input<int?>? totalDeployedResources,

  /// Total number of monitored resources within this condition.
  final pulumi.Input<int?>? totalMonitoredResources,

  /// The timestamp at which this profile was most recently updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditionId': ?conditionId,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'includeAllResources': ?includeAllResources,
      'name': ?name,
      'orgId': ?orgId,
      'profile': ?profile,
      'scope': ?scope,
      'totalDeployedResources': ?totalDeployedResources,
      'totalMonitoredResources': ?totalMonitoredResources,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionId: pulumi.decodeOptionalInput(
        map['conditionId'],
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
      includeAllResources: pulumi.decodeOptionalInput(
        map['includeAllResources'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      orgId: pulumi.decodeOptionalInput(map['orgId'], pulumi.decodeString),
      profile: pulumi.decodeOptionalInput(map['profile'], pulumi.decodeString),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      totalDeployedResources: pulumi.decodeOptionalInput(
        map['totalDeployedResources'],
        pulumi.decodeInt,
      ),
      totalMonitoredResources: pulumi.decodeOptionalInput(
        map['totalMonitoredResources'],
        pulumi.decodeInt,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
