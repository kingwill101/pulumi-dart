// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedOnlineEndpointDeploymentResourcePropertiesResponse({
  final pulumi.Input<String?>? endpointComputeType,

  /// The failure reason if the creation failed.
  final pulumi.Input<String?>? failureReason,
  final pulumi.Input<String?>? model,

  /// Read-only provision state status property.
  required final pulumi.Input<String> provisioningState,

  /// Kind of the deployment.
  /// Expected value is 'managedOnlineEndpoint'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointComputeType': ?endpointComputeType,
      'failureReason': ?failureReason,
      'model': ?model,
      'provisioningState': provisioningState,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointComputeType: pulumi.decodeOptionalInput(
        map['endpointComputeType'],
        pulumi.decodeString,
      ),
      failureReason: pulumi.decodeOptionalInput(
        map['failureReason'],
        pulumi.decodeString,
      ),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
