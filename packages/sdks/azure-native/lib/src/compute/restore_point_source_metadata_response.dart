// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'diagnostics_profile_response.dart';
import 'hardware_profile_response.dart';
import 'osprofile_response.dart';
import 'restore_point_source_vmstorage_profile_response.dart';
import 'security_profile_response.dart';

/// Describes the properties of the Virtual Machine for which the restore point was created. The properties provided are a subset and the snapshot of the overall Virtual Machine properties captured at the time of the restore point creation.
class const RestorePointSourceMetadataResponse({
  /// Gets the diagnostics profile.
  required final pulumi.Input<DiagnosticsProfileResponse> diagnosticsProfile,

  /// Gets the hardware profile.
  required final pulumi.Input<HardwareProfileResponse> hardwareProfile,

  /// HyperVGeneration of the source VM for which restore point is captured.
  required final pulumi.Input<String> hyperVGeneration,

  /// Gets the license type, which is for bring your own license scenario.
  required final pulumi.Input<String> licenseType,

  /// Location of the VM from which the restore point was created.
  required final pulumi.Input<String> location,

  /// Gets the OS profile.
  required final pulumi.Input<OSProfileResponse> osProfile,

  /// Gets the security profile.
  required final pulumi.Input<SecurityProfileResponse> securityProfile,

  /// Gets the storage profile.
  final pulumi.Input<RestorePointSourceVMStorageProfileResponse?>?
  storageProfile,

  /// UserData associated with the source VM for which restore point is captured, which is a base-64 encoded value.
  required final pulumi.Input<String> userData,

  /// Gets the virtual machine unique id.
  required final pulumi.Input<String> vmId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diagnosticsProfile':
          pulumi.Input.mapInputValue<
            DiagnosticsProfileResponse,
            Map<String, dynamic>
          >(diagnosticsProfile, (value) => value.toMap()),
      'hardwareProfile':
          pulumi.Input.mapInputValue<
            HardwareProfileResponse,
            Map<String, dynamic>
          >(hardwareProfile, (value) => value.toMap()),
      'hyperVGeneration': hyperVGeneration,
      'licenseType': licenseType,
      'location': location,
      'osProfile':
          pulumi.Input.mapInputValue<OSProfileResponse, Map<String, dynamic>>(
            osProfile,
            (value) => value.toMap(),
          ),
      'securityProfile':
          pulumi.Input.mapInputValue<
            SecurityProfileResponse,
            Map<String, dynamic>
          >(securityProfile, (value) => value.toMap()),
      'storageProfile':
          ?pulumi.Input.mapOptionalInputValue<
            RestorePointSourceVMStorageProfileResponse,
            Map<String, dynamic>
          >(storageProfile, (value) => value.toMap()),
      'userData': userData,
      'vmId': vmId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diagnosticsProfile: pulumi.decodeObjectInput(
        map['diagnosticsProfile'],
        DiagnosticsProfileResponse.fromMap,
      ),
      hardwareProfile: pulumi.decodeObjectInput(
        map['hardwareProfile'],
        HardwareProfileResponse.fromMap,
      ),
      hyperVGeneration: pulumi.decodeInput(
        map['hyperVGeneration'],
        pulumi.decodeString,
      ),
      licenseType: pulumi.decodeInput(map['licenseType'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      osProfile: pulumi.decodeObjectInput(
        map['osProfile'],
        OSProfileResponse.fromMap,
      ),
      securityProfile: pulumi.decodeObjectInput(
        map['securityProfile'],
        SecurityProfileResponse.fromMap,
      ),
      storageProfile: pulumi.decodeOptionalObjectInput(
        map['storageProfile'],
        RestorePointSourceVMStorageProfileResponse.fromMap,
      ),
      userData: pulumi.decodeInput(map['userData'], pulumi.decodeString),
      vmId: pulumi.decodeInput(map['vmId'], pulumi.decodeString),
    );
  }
}
