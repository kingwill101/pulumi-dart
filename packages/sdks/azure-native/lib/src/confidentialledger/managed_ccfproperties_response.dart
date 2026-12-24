// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_type_response.dart';
import 'member_identity_certificate_response.dart';

/// Additional Managed CCF properties.
class const ManagedCCFPropertiesResponse({
  /// Unique name for the Managed CCF.
  required final pulumi.Input<String> appName,

  /// Endpoint for calling Managed CCF Service.
  required final pulumi.Input<String> appUri,

  /// Deployment Type of Managed CCF
  final pulumi.Input<DeploymentTypeResponse?>? deploymentType,

  /// Endpoint for accessing network identity.
  required final pulumi.Input<String> identityServiceUri,

  /// List of member identity certificates for  Managed CCF
  final pulumi.Input<List<MemberIdentityCertificateResponse>?>?
  memberIdentityCertificates,

  /// Number of CCF nodes in the Managed CCF.
  final pulumi.Input<int?>? nodeCount,

  /// Provisioning state of Managed CCF Resource
  required final pulumi.Input<String> provisioningState,

  /// Object representing RunningState for Managed CCF.
  final pulumi.Input<String?>? runningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appName': appName,
      'appUri': appUri,
      'deploymentType':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentTypeResponse,
            Map<String, dynamic>
          >(deploymentType, (value) => value.toMap()),
      'identityServiceUri': identityServiceUri,
      'memberIdentityCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<MemberIdentityCertificateResponse>,
            List<Map<String, dynamic>>
          >(
            memberIdentityCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  MemberIdentityCertificateResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nodeCount': ?nodeCount,
      'provisioningState': provisioningState,
      'runningState': ?runningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appName: pulumi.decodeInput(map['appName'], pulumi.decodeString),
      appUri: pulumi.decodeInput(map['appUri'], pulumi.decodeString),
      deploymentType: pulumi.decodeOptionalObjectInput(
        map['deploymentType'],
        DeploymentTypeResponse.fromMap,
      ),
      identityServiceUri: pulumi.decodeInput(
        map['identityServiceUri'],
        pulumi.decodeString,
      ),
      memberIdentityCertificates: pulumi.decodeOptionalInput(
        map['memberIdentityCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          MemberIdentityCertificateResponse.fromMap,
        ),
      ),
      nodeCount: pulumi.decodeOptionalInput(map['nodeCount'], pulumi.decodeInt),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      runningState: pulumi.decodeOptionalInput(
        map['runningState'],
        pulumi.decodeString,
      ),
    );
  }
}
