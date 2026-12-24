// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'exascale_db_storage_vault_properties_exascale_db_storage_details.dart';
import 'exascale_db_storage_vault_properties_time_zone.dart';

class const ExascaleDbStorageVaultProperties({
  /// The size of additional flash cache in percentage of high capacity
  /// database storage.
  final pulumi.Input<int?>? additionalFlashCachePercent,

  /// (Output)
  /// The shape attributes of the VM clusters attached to the
  /// ExascaleDbStorageVault.
  final pulumi.Input<List<String>?>? attachedShapeAttributes,

  /// (Output)
  /// The shape attributes available for the VM clusters to be attached to the
  /// ExascaleDbStorageVault.
  final pulumi.Input<List<String>?>? availableShapeAttributes,

  /// The storage details of the ExascaleDbStorageVault.
  /// Structure is documented below.
  required final pulumi.Input<
    ExascaleDbStorageVaultPropertiesExascaleDbStorageDetails
  >
  exascaleDbStorageDetails,

  /// (Output)
  /// Deep link to the OCI console to view this resource.
  final pulumi.Input<String?>? ociUri,

  /// (Output)
  /// The OCID for the ExascaleDbStorageVault.
  final pulumi.Input<String?>? ocid,

  /// (Output)
  /// The state of the ExascaleDbStorageVault.
  /// Possible values:
  /// PROVISIONING
  /// AVAILABLE
  /// UPDATING
  /// TERMINATING
  /// TERMINATED
  /// FAILED
  final pulumi.Input<String?>? state,

  /// Represents a time zone from the
  /// [IANA Time Zone Database](https://www.iana.org/time-zones).
  /// Structure is documented below.
  final pulumi.Input<ExascaleDbStorageVaultPropertiesTimeZone?>? timeZone,

  /// (Output)
  /// The number of VM clusters associated with the ExascaleDbStorageVault.
  final pulumi.Input<int?>? vmClusterCount,

  /// (Output)
  /// The list of VM cluster OCIDs associated with the ExascaleDbStorageVault.
  final pulumi.Input<List<String>?>? vmClusterIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalFlashCachePercent': ?additionalFlashCachePercent,
      'attachedShapeAttributes': ?attachedShapeAttributes,
      'availableShapeAttributes': ?availableShapeAttributes,
      'exascaleDbStorageDetails':
          pulumi.Input.mapInputValue<
            ExascaleDbStorageVaultPropertiesExascaleDbStorageDetails,
            Map<String, dynamic>
          >(exascaleDbStorageDetails, (value) => value.toMap()),
      'ociUri': ?ociUri,
      'ocid': ?ocid,
      'state': ?state,
      'timeZone':
          ?pulumi.Input.mapOptionalInputValue<
            ExascaleDbStorageVaultPropertiesTimeZone,
            Map<String, dynamic>
          >(timeZone, (value) => value.toMap()),
      'vmClusterCount': ?vmClusterCount,
      'vmClusterIds': ?vmClusterIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalFlashCachePercent: pulumi.decodeOptionalInput(
        map['additionalFlashCachePercent'],
        pulumi.decodeInt,
      ),
      attachedShapeAttributes: pulumi.decodeOptionalInput(
        map['attachedShapeAttributes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      availableShapeAttributes: pulumi.decodeOptionalInput(
        map['availableShapeAttributes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      exascaleDbStorageDetails: pulumi.decodeObjectInput(
        map['exascaleDbStorageDetails'],
        ExascaleDbStorageVaultPropertiesExascaleDbStorageDetails.fromMap,
      ),
      ociUri: pulumi.decodeOptionalInput(map['ociUri'], pulumi.decodeString),
      ocid: pulumi.decodeOptionalInput(map['ocid'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      timeZone: pulumi.decodeOptionalObjectInput(
        map['timeZone'],
        ExascaleDbStorageVaultPropertiesTimeZone.fromMap,
      ),
      vmClusterCount: pulumi.decodeOptionalInput(
        map['vmClusterCount'],
        pulumi.decodeInt,
      ),
      vmClusterIds: pulumi.decodeOptionalInput(
        map['vmClusterIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
