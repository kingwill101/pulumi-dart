// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectsPolicyBindingTarget({
  /// Immutable. Full Resource Name of the principal set used for principal access boundary policy bindings.
  /// Examples for each one of the following supported principal set types:
  /// * Project:
  /// * `//cloudresourcemanager.googleapis.com/projects/PROJECT_NUMBER`
  /// * `//cloudresourcemanager.googleapis.com/projects/PROJECT_ID`
  /// * Workload Identity Pool: `//iam.googleapis.com/projects/PROJECT_NUMBER/locations/LOCATION/workloadIdentityPools/WORKLOAD_POOL_ID`
  /// It must be parent by the policy binding's parent (the project).
  final pulumi.Input<String?>? principalSet,

  /// Immutable. Full Resource Name of the resource used for access policy bindings.
  /// Use this together with `policyKind = "ACCESS"`. Examples:
  /// * Project:
  /// * `//cloudresourcemanager.googleapis.com/projects/PROJECT_NUMBER`
  /// * `//cloudresourcemanager.googleapis.com/projects/PROJECT_ID`
  /// It must be the policy binding's parent (the project).
  final pulumi.Input<String?>? resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalSet': ?principalSet,
      'resource': ?resource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalSet: pulumi.decodeOptionalInput(
        map['principalSet'],
        pulumi.decodeString,
      ),
      resource: pulumi.decodeOptionalInput(
        map['resource'],
        pulumi.decodeString,
      ),
    );
  }
}
