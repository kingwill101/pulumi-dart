// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'edge_machine_network_profile_response.dart';
import 'extension_profile_edge_machine_response.dart';
import 'hardware_profile_response.dart';
import 'os_profile_response.dart';
import 'sbe_deployment_package_info_response.dart';
import 'storage_profile_response.dart';

/// Reported properties for edge machine.
class const EdgeMachineReportedPropertiesResponse({
  /// Extension details for edge machine.
  required final pulumi.Input<ExtensionProfileEdgeMachineResponse>
  extensionProfile,

  /// Hardware related information for edge machine.
  required final pulumi.Input<HardwareProfileResponse> hardwareProfile,

  /// Last time data reported.
  required final pulumi.Input<String> lastUpdated,

  /// Network details for edge machine.
  required final pulumi.Input<EdgeMachineNetworkProfileResponse> networkProfile,

  /// OS Properties for edge machine.
  required final pulumi.Input<OsProfileResponse> osProfile,

  /// Solution builder extension (SBE) deployment package information.
  required final pulumi.Input<SbeDeploymentPackageInfoResponse>
  sbeDeploymentPackageInfo,

  /// Storage related information for edge machine.
  required final pulumi.Input<StorageProfileResponse> storageProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extensionProfile':
          pulumi.Input.mapInputValue<
            ExtensionProfileEdgeMachineResponse,
            Map<String, dynamic>
          >(extensionProfile, (value) => value.toMap()),
      'hardwareProfile':
          pulumi.Input.mapInputValue<
            HardwareProfileResponse,
            Map<String, dynamic>
          >(hardwareProfile, (value) => value.toMap()),
      'lastUpdated': lastUpdated,
      'networkProfile':
          pulumi.Input.mapInputValue<
            EdgeMachineNetworkProfileResponse,
            Map<String, dynamic>
          >(networkProfile, (value) => value.toMap()),
      'osProfile':
          pulumi.Input.mapInputValue<OsProfileResponse, Map<String, dynamic>>(
            osProfile,
            (value) => value.toMap(),
          ),
      'sbeDeploymentPackageInfo':
          pulumi.Input.mapInputValue<
            SbeDeploymentPackageInfoResponse,
            Map<String, dynamic>
          >(sbeDeploymentPackageInfo, (value) => value.toMap()),
      'storageProfile':
          pulumi.Input.mapInputValue<
            StorageProfileResponse,
            Map<String, dynamic>
          >(storageProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extensionProfile: pulumi.decodeObjectInput(
        map['extensionProfile'],
        ExtensionProfileEdgeMachineResponse.fromMap,
      ),
      hardwareProfile: pulumi.decodeObjectInput(
        map['hardwareProfile'],
        HardwareProfileResponse.fromMap,
      ),
      lastUpdated: pulumi.decodeInput(map['lastUpdated'], pulumi.decodeString),
      networkProfile: pulumi.decodeObjectInput(
        map['networkProfile'],
        EdgeMachineNetworkProfileResponse.fromMap,
      ),
      osProfile: pulumi.decodeObjectInput(
        map['osProfile'],
        OsProfileResponse.fromMap,
      ),
      sbeDeploymentPackageInfo: pulumi.decodeObjectInput(
        map['sbeDeploymentPackageInfo'],
        SbeDeploymentPackageInfoResponse.fromMap,
      ),
      storageProfile: pulumi.decodeObjectInput(
        map['storageProfile'],
        StorageProfileResponse.fromMap,
      ),
    );
  }
}
