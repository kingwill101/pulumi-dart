// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extension_profile_response.dart';
import 'hci_network_profile_response.dart';
import 'hci_os_profile_response.dart';
import 'sbe_deployment_package_info_response.dart';

/// The device Configuration for HCI device.
class const HciReportedPropertiesResponse({
  /// edge device state.
  required final pulumi.Input<String> deviceState,

  /// Extensions details for edge device.
  required final pulumi.Input<ExtensionProfileResponse> extensionProfile,

  /// HCI device network information.
  required final pulumi.Input<HciNetworkProfileResponse> networkProfile,

  /// HCI device OS specific information.
  required final pulumi.Input<HciOsProfileResponse> osProfile,

  /// Solution builder extension (SBE) deployment package information.
  required final pulumi.Input<SbeDeploymentPackageInfoResponse>
  sbeDeploymentPackageInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceState': deviceState,
      'extensionProfile':
          pulumi.Input.mapInputValue<
            ExtensionProfileResponse,
            Map<String, dynamic>
          >(extensionProfile, (value) => value.toMap()),
      'networkProfile':
          pulumi.Input.mapInputValue<
            HciNetworkProfileResponse,
            Map<String, dynamic>
          >(networkProfile, (value) => value.toMap()),
      'osProfile':
          pulumi.Input.mapInputValue<
            HciOsProfileResponse,
            Map<String, dynamic>
          >(osProfile, (value) => value.toMap()),
      'sbeDeploymentPackageInfo':
          pulumi.Input.mapInputValue<
            SbeDeploymentPackageInfoResponse,
            Map<String, dynamic>
          >(sbeDeploymentPackageInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceState: pulumi.decodeInput(map['deviceState'], pulumi.decodeString),
      extensionProfile: pulumi.decodeObjectInput(
        map['extensionProfile'],
        ExtensionProfileResponse.fromMap,
      ),
      networkProfile: pulumi.decodeObjectInput(
        map['networkProfile'],
        HciNetworkProfileResponse.fromMap,
      ),
      osProfile: pulumi.decodeObjectInput(
        map['osProfile'],
        HciOsProfileResponse.fromMap,
      ),
      sbeDeploymentPackageInfo: pulumi.decodeObjectInput(
        map['sbeDeploymentPackageInfo'],
        SbeDeploymentPackageInfoResponse.fromMap,
      ),
    );
  }
}
