// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mab_container_extended_info_response.dart';
import 'mabcontainer_health_details_response.dart';

/// Container with items backed up using MAB backup engine.
class const MabContainerResponse({
  /// Agent version of this container.
  final pulumi.Input<String?>? agentVersion,

  /// Type of backup management for the container.
  final pulumi.Input<String?>? backupManagementType,

  /// Can the container be registered one more time.
  final pulumi.Input<bool?>? canReRegister,

  /// Health state of mab container.
  final pulumi.Input<String?>? containerHealthState,

  /// ContainerID represents the container.
  final pulumi.Input<double?>? containerId,

  /// Type of the container. The value of this property for: 1. Compute Azure VM is Microsoft.Compute/virtualMachines 2.
  /// Classic Compute Azure VM is Microsoft.ClassicCompute/virtualMachines 3. Windows machines (like MAB, DPM etc) is
  /// Windows 4. Azure SQL instance is AzureSqlContainer. 5. Storage containers is StorageContainer. 6. Azure workload
  /// Backup is VMAppContainer
  /// Expected value is 'Windows'.
  required final pulumi.Input<String> containerType,

  /// Additional information for this container
  final pulumi.Input<MabContainerExtendedInfoResponse?>? extendedInfo,

  /// Friendly name of the container.
  final pulumi.Input<String?>? friendlyName,

  /// Status of health of the container.
  final pulumi.Input<String?>? healthStatus,

  /// Health details on this mab container.
  final pulumi.Input<List<MABContainerHealthDetailsResponse>?>?
  mabContainerHealthDetails,

  /// Type of the protectable object associated with this container
  final pulumi.Input<String?>? protectableObjectType,

  /// Number of items backed up in this container.
  final pulumi.Input<double?>? protectedItemCount,

  /// Status of registration of the container with the Recovery Services Vault.
  final pulumi.Input<String?>? registrationStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentVersion': ?agentVersion,
      'backupManagementType': ?backupManagementType,
      'canReRegister': ?canReRegister,
      'containerHealthState': ?containerHealthState,
      'containerId': ?containerId,
      'containerType': containerType,
      'extendedInfo':
          ?pulumi.Input.mapOptionalInputValue<
            MabContainerExtendedInfoResponse,
            Map<String, dynamic>
          >(extendedInfo, (value) => value.toMap()),
      'friendlyName': ?friendlyName,
      'healthStatus': ?healthStatus,
      'mabContainerHealthDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<MABContainerHealthDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            mabContainerHealthDetails,
            (value) =>
                pulumi.Input.encodeList<
                  MABContainerHealthDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protectableObjectType': ?protectableObjectType,
      'protectedItemCount': ?protectedItemCount,
      'registrationStatus': ?registrationStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentVersion: pulumi.decodeOptionalInput(
        map['agentVersion'],
        pulumi.decodeString,
      ),
      backupManagementType: pulumi.decodeOptionalInput(
        map['backupManagementType'],
        pulumi.decodeString,
      ),
      canReRegister: pulumi.decodeOptionalInput(
        map['canReRegister'],
        pulumi.decodeBool,
      ),
      containerHealthState: pulumi.decodeOptionalInput(
        map['containerHealthState'],
        pulumi.decodeString,
      ),
      containerId: pulumi.decodeOptionalInput(
        map['containerId'],
        pulumi.decodeNumber,
      ),
      containerType: pulumi.decodeInput(
        map['containerType'],
        pulumi.decodeString,
      ),
      extendedInfo: pulumi.decodeOptionalObjectInput(
        map['extendedInfo'],
        MabContainerExtendedInfoResponse.fromMap,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      healthStatus: pulumi.decodeOptionalInput(
        map['healthStatus'],
        pulumi.decodeString,
      ),
      mabContainerHealthDetails: pulumi.decodeOptionalInput(
        map['mabContainerHealthDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          MABContainerHealthDetailsResponse.fromMap,
        ),
      ),
      protectableObjectType: pulumi.decodeOptionalInput(
        map['protectableObjectType'],
        pulumi.decodeString,
      ),
      protectedItemCount: pulumi.decodeOptionalInput(
        map['protectedItemCount'],
        pulumi.decodeNumber,
      ),
      registrationStatus: pulumi.decodeOptionalInput(
        map['registrationStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
