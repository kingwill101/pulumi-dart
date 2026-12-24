// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_exascale_db_storage_vaults_exascale_db_storage_vault_property_exascale_db_storage_detail.dart';
import 'get_exascale_db_storage_vaults_exascale_db_storage_vault_property_time_zone.dart';

class const GetExascaleDbStorageVaultsExascaleDbStorageVaultProperty({
  /// The size of additional flash cache in percentage of high capacity
  /// database storage.
  required final pulumi.Input<int> additionalFlashCachePercent,

  /// The shape attributes of the VM clusters attached to the
  /// ExascaleDbStorageVault.
  required final pulumi.Input<List<String>> attachedShapeAttributes,

  /// The shape attributes available for the VM clusters to be attached to the
  /// ExascaleDbStorageVault.
  required final pulumi.Input<List<String>> availableShapeAttributes,

  /// The storage details of the ExascaleDbStorageVault.
  required final pulumi.Input<
    List<
      GetExascaleDbStorageVaultsExascaleDbStorageVaultPropertyExascaleDbStorageDetail
    >
  >
  exascaleDbStorageDetails,

  /// Deep link to the OCI console to view this resource.
  required final pulumi.Input<String> ociUri,

  /// The OCID for the ExascaleDbStorageVault.
  required final pulumi.Input<String> ocid,

  /// The state of the ExascaleDbStorageVault.
  /// Possible values:
  /// PROVISIONING
  /// AVAILABLE
  /// UPDATING
  /// TERMINATING
  /// TERMINATED
  /// FAILED
  required final pulumi.Input<String> state,

  /// Represents a time zone from the
  /// [IANA Time Zone Database](https://www.iana.org/time-zones).
  required final pulumi.Input<
    List<GetExascaleDbStorageVaultsExascaleDbStorageVaultPropertyTimeZone>
  >
  timeZones,

  /// The number of VM clusters associated with the ExascaleDbStorageVault.
  required final pulumi.Input<int> vmClusterCount,

  /// The list of VM cluster OCIDs associated with the ExascaleDbStorageVault.
  required final pulumi.Input<List<String>> vmClusterIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalFlashCachePercent': additionalFlashCachePercent,
      'attachedShapeAttributes': attachedShapeAttributes,
      'availableShapeAttributes': availableShapeAttributes,
      'exascaleDbStorageDetails':
          pulumi.Input.mapInputValue<
            List<
              GetExascaleDbStorageVaultsExascaleDbStorageVaultPropertyExascaleDbStorageDetail
            >,
            List<Map<String, dynamic>>
          >(
            exascaleDbStorageDetails,
            (value) =>
                pulumi.Input.encodeList<
                  GetExascaleDbStorageVaultsExascaleDbStorageVaultPropertyExascaleDbStorageDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ociUri': ociUri,
      'ocid': ocid,
      'state': state,
      'timeZones':
          pulumi.Input.mapInputValue<
            List<
              GetExascaleDbStorageVaultsExascaleDbStorageVaultPropertyTimeZone
            >,
            List<Map<String, dynamic>>
          >(
            timeZones,
            (value) =>
                pulumi.Input.encodeList<
                  GetExascaleDbStorageVaultsExascaleDbStorageVaultPropertyTimeZone,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vmClusterCount': vmClusterCount,
      'vmClusterIds': vmClusterIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalFlashCachePercent: pulumi.decodeInput(
        map['additionalFlashCachePercent'],
        pulumi.decodeInt,
      ),
      attachedShapeAttributes: pulumi.decodeInput(
        map['attachedShapeAttributes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      availableShapeAttributes: pulumi.decodeInput(
        map['availableShapeAttributes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      exascaleDbStorageDetails: pulumi.decodeInput(
        map['exascaleDbStorageDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          GetExascaleDbStorageVaultsExascaleDbStorageVaultPropertyExascaleDbStorageDetail
              .fromMap,
        ),
      ),
      ociUri: pulumi.decodeInput(map['ociUri'], pulumi.decodeString),
      ocid: pulumi.decodeInput(map['ocid'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      timeZones: pulumi.decodeInput(
        map['timeZones'],
        (value) => pulumi.decodeObjectList(
          value,
          GetExascaleDbStorageVaultsExascaleDbStorageVaultPropertyTimeZone
              .fromMap,
        ),
      ),
      vmClusterCount: pulumi.decodeInput(
        map['vmClusterCount'],
        pulumi.decodeInt,
      ),
      vmClusterIds: pulumi.decodeInput(
        map['vmClusterIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
