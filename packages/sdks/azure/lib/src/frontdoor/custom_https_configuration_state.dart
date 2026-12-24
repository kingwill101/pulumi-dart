// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_https_configuration_custom_https_configuration.dart';

/// Input properties used for looking up and filtering CustomHttpsConfiguration resources.
class const CustomHttpsConfigurationState({
  /// A `customHttpsConfiguration` block as defined above.
  final pulumi.Input<CustomHttpsConfigurationCustomHttpsConfiguration?>?
  customHttpsConfiguration,

  /// Should the HTTPS protocol be enabled for this custom domain associated with the Front Door?
  final pulumi.Input<bool?>? customHttpsProvisioningEnabled,

  /// The ID of the Front Door Frontend Endpoint which this configuration refers to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? frontendEndpointId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customHttpsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CustomHttpsConfigurationCustomHttpsConfiguration,
            Map<String, dynamic>
          >(customHttpsConfiguration, (value) => value.toMap()),
      'customHttpsProvisioningEnabled': ?customHttpsProvisioningEnabled,
      'frontendEndpointId': ?frontendEndpointId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customHttpsConfiguration: pulumi.decodeOptionalObjectInput(
        map['customHttpsConfiguration'],
        CustomHttpsConfigurationCustomHttpsConfiguration.fromMap,
      ),
      customHttpsProvisioningEnabled: pulumi.decodeOptionalInput(
        map['customHttpsProvisioningEnabled'],
        pulumi.decodeBool,
      ),
      frontendEndpointId: pulumi.decodeOptionalInput(
        map['frontendEndpointId'],
        pulumi.decodeString,
      ),
    );
  }
}
