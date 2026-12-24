// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_disk_details_response_vmmigration_v1alpha1.dart';
import 'vm_capabilities_response_vmmigration_v1alpha1.dart';

/// Represent the source Azure VM details.
class const AzureSourceVmDetailsResponseVmmigrationV1alpha1({
  /// The total size of the disks being migrated in bytes.
  required final pulumi.Input<String> committedStorageBytes,

  /// The disks attached to the source VM.
  required final pulumi.Input<List<AzureDiskDetailsResponseVmmigrationV1alpha1>>
  disks,

  /// The firmware type of the source VM.
  required final pulumi.Input<String> firmware,

  /// Information about VM capabilities needed for some Compute Engine features.
  required final pulumi.Input<VmCapabilitiesResponseVmmigrationV1alpha1>
  vmCapabilitiesInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'committedStorageBytes': committedStorageBytes,
      'disks':
          pulumi.Input.mapInputValue<
            List<AzureDiskDetailsResponseVmmigrationV1alpha1>,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) =>
                pulumi.Input.encodeList<
                  AzureDiskDetailsResponseVmmigrationV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'firmware': firmware,
      'vmCapabilitiesInfo':
          pulumi.Input.mapInputValue<
            VmCapabilitiesResponseVmmigrationV1alpha1,
            Map<String, dynamic>
          >(vmCapabilitiesInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      committedStorageBytes: pulumi.decodeInput(
        map['committedStorageBytes'],
        pulumi.decodeString,
      ),
      disks: pulumi.decodeInput(
        map['disks'],
        (value) => pulumi.decodeObjectList(
          value,
          AzureDiskDetailsResponseVmmigrationV1alpha1.fromMap,
        ),
      ),
      firmware: pulumi.decodeInput(map['firmware'], pulumi.decodeString),
      vmCapabilitiesInfo: pulumi.decodeObjectInput(
        map['vmCapabilitiesInfo'],
        VmCapabilitiesResponseVmmigrationV1alpha1.fromMap,
      ),
    );
  }
}
