// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_configuration_response.dart';
import 'hci_reported_properties_response.dart';

/// properties for Arc-enabled edge device with HCI OS.
class const HciEdgeDevicePropertiesResponse({
  /// Device Configuration
  final pulumi.Input<DeviceConfigurationResponse?>? deviceConfiguration,

  /// Provisioning state of edgeDevice resource
  required final pulumi.Input<String> provisioningState,

  /// The instance view of all current configurations on HCI device.
  required final pulumi.Input<HciReportedPropertiesResponse> reportedProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DeviceConfigurationResponse,
            Map<String, dynamic>
          >(deviceConfiguration, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'reportedProperties':
          pulumi.Input.mapInputValue<
            HciReportedPropertiesResponse,
            Map<String, dynamic>
          >(reportedProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceConfiguration: pulumi.decodeOptionalObjectInput(
        map['deviceConfiguration'],
        DeviceConfigurationResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      reportedProperties: pulumi.decodeObjectInput(
        map['reportedProperties'],
        HciReportedPropertiesResponse.fromMap,
      ),
    );
  }
}
