// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedOnlineEndpointDeploymentResourceProperties({
  final pulumi.Input<dynamic>? endpointComputeType,

  /// The failure reason if the creation failed.
  final pulumi.Input<String?>? failureReason,
  final pulumi.Input<String?>? model,

  /// Kind of the deployment.
  /// Expected value is 'managedOnlineEndpoint'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointComputeType': ?endpointComputeType,
      'failureReason': ?failureReason,
      'model': ?model,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointComputeType: pulumi.decodeOptionalInput(
        map['endpointComputeType'],
        (value) => value,
      ),
      failureReason: pulumi.decodeOptionalInput(
        map['failureReason'],
        pulumi.decodeString,
      ),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
