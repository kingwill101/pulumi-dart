// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'generic_container_extended_info_response.dart';

/// Base class for generic container of backup items
class const GenericContainerResponse({
  /// Type of backup management for the container.
  final pulumi.Input<String?>? backupManagementType,

  /// Type of the container. The value of this property for: 1. Compute Azure VM is Microsoft.Compute/virtualMachines 2.
  /// Classic Compute Azure VM is Microsoft.ClassicCompute/virtualMachines 3. Windows machines (like MAB, DPM etc) is
  /// Windows 4. Azure SQL instance is AzureSqlContainer. 5. Storage containers is StorageContainer. 6. Azure workload
  /// Backup is VMAppContainer
  /// Expected value is 'GenericContainer'.
  required final pulumi.Input<String> containerType,

  /// Extended information (not returned in List container API calls)
  final pulumi.Input<GenericContainerExtendedInfoResponse?>?
  extendedInformation,

  /// Name of the container's fabric
  final pulumi.Input<String?>? fabricName,

  /// Friendly name of the container.
  final pulumi.Input<String?>? friendlyName,

  /// Status of health of the container.
  final pulumi.Input<String?>? healthStatus,

  /// Type of the protectable object associated with this container
  final pulumi.Input<String?>? protectableObjectType,

  /// Status of registration of the container with the Recovery Services Vault.
  final pulumi.Input<String?>? registrationStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupManagementType': ?backupManagementType,
      'containerType': containerType,
      'extendedInformation':
          ?pulumi.Input.mapOptionalInputValue<
            GenericContainerExtendedInfoResponse,
            Map<String, dynamic>
          >(extendedInformation, (value) => value.toMap()),
      'fabricName': ?fabricName,
      'friendlyName': ?friendlyName,
      'healthStatus': ?healthStatus,
      'protectableObjectType': ?protectableObjectType,
      'registrationStatus': ?registrationStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupManagementType: pulumi.decodeOptionalInput(
        map['backupManagementType'],
        pulumi.decodeString,
      ),
      containerType: pulumi.decodeInput(
        map['containerType'],
        pulumi.decodeString,
      ),
      extendedInformation: pulumi.decodeOptionalObjectInput(
        map['extendedInformation'],
        GenericContainerExtendedInfoResponse.fromMap,
      ),
      fabricName: pulumi.decodeOptionalInput(
        map['fabricName'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      healthStatus: pulumi.decodeOptionalInput(
        map['healthStatus'],
        pulumi.decodeString,
      ),
      protectableObjectType: pulumi.decodeOptionalInput(
        map['protectableObjectType'],
        pulumi.decodeString,
      ),
      registrationStatus: pulumi.decodeOptionalInput(
        map['registrationStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
