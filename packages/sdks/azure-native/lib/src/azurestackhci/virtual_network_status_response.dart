// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_network_status_response_provisioning_status.dart';

/// The observed state of virtual networks
class const VirtualNetworkStatusResponse({
  /// VirtualNetwork provisioning error code
  final pulumi.Input<String?>? errorCode,

  /// Descriptive error message
  final pulumi.Input<String?>? errorMessage,
  final pulumi.Input<VirtualNetworkStatusResponseProvisioningStatus?>?
  provisioningStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorCode': ?errorCode,
      'errorMessage': ?errorMessage,
      'provisioningStatus':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkStatusResponseProvisioningStatus,
            Map<String, dynamic>
          >(provisioningStatus, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorCode: pulumi.decodeOptionalInput(
        map['errorCode'],
        pulumi.decodeString,
      ),
      errorMessage: pulumi.decodeOptionalInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      provisioningStatus: pulumi.decodeOptionalObjectInput(
        map['provisioningStatus'],
        VirtualNetworkStatusResponseProvisioningStatus.fromMap,
      ),
    );
  }
}
