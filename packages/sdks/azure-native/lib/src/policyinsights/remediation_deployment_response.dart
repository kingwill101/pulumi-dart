// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_definition_response.dart';

/// Details of a single deployment created by the remediation.
class const RemediationDeploymentResponse({
  /// The time at which the remediation was created.
  required final pulumi.Input<String> createdOn,

  /// Resource ID of the template deployment that will remediate the resource.
  required final pulumi.Input<String> deploymentId,

  /// Error encountered while remediated the resource.
  required final pulumi.Input<ErrorDefinitionResponse> error,

  /// The time at which the remediation deployment was last updated.
  required final pulumi.Input<String> lastUpdatedOn,

  /// Resource ID of the resource that is being remediated by the deployment.
  required final pulumi.Input<String> remediatedResourceId,

  /// Location of the resource that is being remediated.
  required final pulumi.Input<String> resourceLocation,

  /// Status of the remediation deployment.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': createdOn,
      'deploymentId': deploymentId,
      'error':
          pulumi.Input.mapInputValue<
            ErrorDefinitionResponse,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'lastUpdatedOn': lastUpdatedOn,
      'remediatedResourceId': remediatedResourceId,
      'resourceLocation': resourceLocation,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      deploymentId: pulumi.decodeInput(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeObjectInput(
        map['error'],
        ErrorDefinitionResponse.fromMap,
      ),
      lastUpdatedOn: pulumi.decodeInput(
        map['lastUpdatedOn'],
        pulumi.decodeString,
      ),
      remediatedResourceId: pulumi.decodeInput(
        map['remediatedResourceId'],
        pulumi.decodeString,
      ),
      resourceLocation: pulumi.decodeInput(
        map['resourceLocation'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
