// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering IngressPolicy resources.
class const IngressPolicyState({
  /// The name of the Access Policy this resource belongs to.
  final pulumi.Input<String?>? accessPolicyId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The name of the Service Perimeter to add this resource to.
  final pulumi.Input<String?>? ingressPolicyName,

  /// A GCP resource that is inside of the service perimeter.
  final pulumi.Input<String?>? resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicyId': ?accessPolicyId,
      'deletionPolicy': ?deletionPolicy,
      'ingressPolicyName': ?ingressPolicyName,
      'resource': ?resource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicyId: pulumi.decodeOptionalInput(
        map['accessPolicyId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      ingressPolicyName: pulumi.decodeOptionalInput(
        map['ingressPolicyName'],
        pulumi.decodeString,
      ),
      resource: pulumi.decodeOptionalInput(
        map['resource'],
        pulumi.decodeString,
      ),
    );
  }
}
