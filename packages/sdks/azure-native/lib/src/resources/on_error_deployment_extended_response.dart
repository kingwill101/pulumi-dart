// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Deployment on error behavior with additional details.
class const OnErrorDeploymentExtendedResponse({
  /// The deployment to be used on error case.
  final pulumi.Input<String?>? deploymentName,

  /// The state of the provisioning for the on error deployment.
  required final pulumi.Input<String> provisioningState,

  /// The deployment on error behavior type. Possible values are LastSuccessful and SpecificDeployment.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentName': ?deploymentName,
      'provisioningState': provisioningState,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentName: pulumi.decodeOptionalInput(
        map['deploymentName'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
