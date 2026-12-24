// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'onboarding_configuration_response.dart';
import 'os_provision_profile_response.dart';
import 'target_device_configuration_response.dart';
import 'user_details_response.dart';

/// Represents a provisioning request.
class const ProvisioningRequestResponse({
  /// Base64 encoded custom configuration for CAPI to use
  final pulumi.Input<String?>? customConfiguration,

  /// Device configuration.
  final pulumi.Input<TargetDeviceConfigurationResponse?>? deviceConfiguration,

  /// Onboarding configuration.
  final pulumi.Input<OnboardingConfigurationResponse?>? onboardingConfiguration,

  /// Operating system profile.
  required final pulumi.Input<OsProvisionProfileResponse> osProfile,

  /// Target operating system to support polymorphic resource.
  required final pulumi.Input<String> target,

  /// User configuration.
  final pulumi.Input<List<UserDetailsResponse>?>? userDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customConfiguration': ?customConfiguration,
      'deviceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TargetDeviceConfigurationResponse,
            Map<String, dynamic>
          >(deviceConfiguration, (value) => value.toMap()),
      'onboardingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            OnboardingConfigurationResponse,
            Map<String, dynamic>
          >(onboardingConfiguration, (value) => value.toMap()),
      'osProfile':
          pulumi.Input.mapInputValue<
            OsProvisionProfileResponse,
            Map<String, dynamic>
          >(osProfile, (value) => value.toMap()),
      'target': target,
      'userDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            userDetails,
            (value) =>
                pulumi.Input.encodeList<
                  UserDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customConfiguration: pulumi.decodeOptionalInput(
        map['customConfiguration'],
        pulumi.decodeString,
      ),
      deviceConfiguration: pulumi.decodeOptionalObjectInput(
        map['deviceConfiguration'],
        TargetDeviceConfigurationResponse.fromMap,
      ),
      onboardingConfiguration: pulumi.decodeOptionalObjectInput(
        map['onboardingConfiguration'],
        OnboardingConfigurationResponse.fromMap,
      ),
      osProfile: pulumi.decodeObjectInput(
        map['osProfile'],
        OsProvisionProfileResponse.fromMap,
      ),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
      userDetails: pulumi.decodeOptionalInput(
        map['userDetails'],
        (value) => pulumi.decodeObjectList(value, UserDetailsResponse.fromMap),
      ),
    );
  }
}
