// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'provisioning_details_response.dart';

/// Device details.
class const DeviceDetailsResponse({
  /// Device serial number to be displayed.
  required final pulumi.Input<String> displaySerialNumber,

  /// Management Resource Id.
  required final pulumi.Input<String> managementResourceId,

  /// Management Resource Tenant ID.
  required final pulumi.Input<String> managementResourceTenantId,

  /// Provisioning Details for the device.
  required final pulumi.Input<ProvisioningDetailsResponse> provisioningDetails,

  /// Determining nature of provisioning that the configuration supports.
  required final pulumi.Input<String> provisioningSupport,

  /// Device serial number.
  required final pulumi.Input<String> serialNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displaySerialNumber': displaySerialNumber,
      'managementResourceId': managementResourceId,
      'managementResourceTenantId': managementResourceTenantId,
      'provisioningDetails':
          pulumi.Input.mapInputValue<
            ProvisioningDetailsResponse,
            Map<String, dynamic>
          >(provisioningDetails, (value) => value.toMap()),
      'provisioningSupport': provisioningSupport,
      'serialNumber': serialNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displaySerialNumber: pulumi.decodeInput(
        map['displaySerialNumber'],
        pulumi.decodeString,
      ),
      managementResourceId: pulumi.decodeInput(
        map['managementResourceId'],
        pulumi.decodeString,
      ),
      managementResourceTenantId: pulumi.decodeInput(
        map['managementResourceTenantId'],
        pulumi.decodeString,
      ),
      provisioningDetails: pulumi.decodeObjectInput(
        map['provisioningDetails'],
        ProvisioningDetailsResponse.fromMap,
      ),
      provisioningSupport: pulumi.decodeInput(
        map['provisioningSupport'],
        pulumi.decodeString,
      ),
      serialNumber: pulumi.decodeInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
    );
  }
}
