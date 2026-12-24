// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'target_device_configuration_response.dart';

/// Site Details consists of common configurations.
class const SiteDetailsResponse({
  /// Edge Device configuration received from site common configuration.
  final pulumi.Input<TargetDeviceConfigurationResponse?>? deviceConfiguration,

  /// Site resource Id to be set during Edge Machine resource creation.
  required final pulumi.Input<String> siteResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TargetDeviceConfigurationResponse,
            Map<String, dynamic>
          >(deviceConfiguration, (value) => value.toMap()),
      'siteResourceId': siteResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceConfiguration: pulumi.decodeOptionalObjectInput(
        map['deviceConfiguration'],
        TargetDeviceConfigurationResponse.fromMap,
      ),
      siteResourceId: pulumi.decodeInput(
        map['siteResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
