// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Connected Partner Resource Properties
class const ConnectedPartnerResourcePropertiesResponse({
  /// The azure resource Id of the deployment.
  final pulumi.Input<String?>? azureResourceId,

  /// The location of the deployment.
  final pulumi.Input<String?>? location,

  /// Elastic deployment name
  final pulumi.Input<String?>? partnerDeploymentName,

  /// Deployment URL of the elasticsearch in Elastic cloud deployment.
  final pulumi.Input<String?>? partnerDeploymentUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureResourceId': ?azureResourceId,
      'location': ?location,
      'partnerDeploymentName': ?partnerDeploymentName,
      'partnerDeploymentUri': ?partnerDeploymentUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureResourceId: pulumi.decodeOptionalInput(
        map['azureResourceId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      partnerDeploymentName: pulumi.decodeOptionalInput(
        map['partnerDeploymentName'],
        pulumi.decodeString,
      ),
      partnerDeploymentUri: pulumi.decodeOptionalInput(
        map['partnerDeploymentUri'],
        pulumi.decodeString,
      ),
    );
  }
}
