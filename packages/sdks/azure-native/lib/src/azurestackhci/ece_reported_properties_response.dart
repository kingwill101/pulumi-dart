// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ece_action_status_response.dart';

/// The DeploymentStatus of AzureStackHCI Cluster.
class const EceReportedPropertiesResponse({
  /// Deployment status of AzureStackHCI Cluster Deployment.
  required final pulumi.Input<EceActionStatusResponse> deploymentStatus,

  /// validation status of AzureStackHCI Cluster Deployment.
  required final pulumi.Input<EceActionStatusResponse> validationStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentStatus':
          pulumi.Input.mapInputValue<
            EceActionStatusResponse,
            Map<String, dynamic>
          >(deploymentStatus, (value) => value.toMap()),
      'validationStatus':
          pulumi.Input.mapInputValue<
            EceActionStatusResponse,
            Map<String, dynamic>
          >(validationStatus, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentStatus: pulumi.decodeObjectInput(
        map['deploymentStatus'],
        EceActionStatusResponse.fromMap,
      ),
      validationStatus: pulumi.decodeObjectInput(
        map['validationStatus'],
        EceActionStatusResponse.fromMap,
      ),
    );
  }
}
