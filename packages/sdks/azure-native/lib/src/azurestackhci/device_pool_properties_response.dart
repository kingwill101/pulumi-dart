// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_detail_response.dart';
import 'operation_detail_response.dart';

/// Properties for device pool.
class const DevicePoolPropertiesResponse({
  /// Unique, immutable resource id.
  required final pulumi.Input<String> cloudId,

  /// Custom Location Name for the pool, default: &lt;DevicePoolName&gt;-CL
  final pulumi.Input<String?>? customLocationName,

  /// Custom Location Resource Id for the pool
  required final pulumi.Input<String> customLocationResourceId,

  /// List of machines in device pool.
  final pulumi.Input<List<DeviceDetailResponse>?>? devices,

  /// Managed resource group name for the pool
  final pulumi.Input<String?>? managedResourceGroup,

  /// operation status details for device pool.
  required final pulumi.Input<List<OperationDetailResponse>> operationDetails,

  /// The provisioning state of a resource.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudId': cloudId,
      'customLocationName': ?customLocationName,
      'customLocationResourceId': customLocationResourceId,
      'devices':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeviceDetailResponse>,
            List<Map<String, dynamic>>
          >(
            devices,
            (value) =>
                pulumi.Input.encodeList<
                  DeviceDetailResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managedResourceGroup': ?managedResourceGroup,
      'operationDetails':
          pulumi.Input.mapInputValue<
            List<OperationDetailResponse>,
            List<Map<String, dynamic>>
          >(
            operationDetails,
            (value) =>
                pulumi.Input.encodeList<
                  OperationDetailResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudId: pulumi.decodeInput(map['cloudId'], pulumi.decodeString),
      customLocationName: pulumi.decodeOptionalInput(
        map['customLocationName'],
        pulumi.decodeString,
      ),
      customLocationResourceId: pulumi.decodeInput(
        map['customLocationResourceId'],
        pulumi.decodeString,
      ),
      devices: pulumi.decodeOptionalInput(
        map['devices'],
        (value) => pulumi.decodeObjectList(value, DeviceDetailResponse.fromMap),
      ),
      managedResourceGroup: pulumi.decodeOptionalInput(
        map['managedResourceGroup'],
        pulumi.decodeString,
      ),
      operationDetails: pulumi.decodeInput(
        map['operationDetails'],
        (value) =>
            pulumi.decodeObjectList(value, OperationDetailResponse.fromMap),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
