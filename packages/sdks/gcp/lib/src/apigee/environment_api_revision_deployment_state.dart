// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering EnvironmentApiRevisionDeployment resources.
class const EnvironmentApiRevisionDeploymentState({
  /// Apigee API proxy name.
  final pulumi.Input<String?>? api,

  /// Basepaths associated with the deployed proxy.
  final pulumi.Input<List<String>?>? basepaths,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// RFC3339 timestamp when deployment started.
  final pulumi.Input<String?>? deployStartTime,

  /// Apigee environment name.
  final pulumi.Input<String?>? environment,

  /// Apigee organization ID.
  final pulumi.Input<String?>? orgId,

  /// If true, replaces other deployed revisions of this proxy in the environment.
  final pulumi.Input<bool?>? override,

  /// API proxy revision number to deploy.
  final pulumi.Input<int?>? revision,

  /// If true, enables sequenced rollout for safe traffic switching.
  final pulumi.Input<bool?>? sequencedRollout,

  /// Optional service account the deployed proxy runs as.
  final pulumi.Input<String?>? serviceAccount,

  /// Deployment state reported by Apigee.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'api': ?api,
      'basepaths': ?basepaths,
      'deletionPolicy': ?deletionPolicy,
      'deployStartTime': ?deployStartTime,
      'environment': ?environment,
      'orgId': ?orgId,
      'override': ?override,
      'revision': ?revision,
      'sequencedRollout': ?sequencedRollout,
      'serviceAccount': ?serviceAccount,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      api: pulumi.decodeOptionalInput(map['api'], pulumi.decodeString),
      basepaths: pulumi.decodeOptionalInput(
        map['basepaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deployStartTime: pulumi.decodeOptionalInput(
        map['deployStartTime'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        pulumi.decodeString,
      ),
      orgId: pulumi.decodeOptionalInput(map['orgId'], pulumi.decodeString),
      override: pulumi.decodeOptionalInput(map['override'], pulumi.decodeBool),
      revision: pulumi.decodeOptionalInput(map['revision'], pulumi.decodeInt),
      sequencedRollout: pulumi.decodeOptionalInput(
        map['sequencedRollout'],
        pulumi.decodeBool,
      ),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
