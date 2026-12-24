// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vm_capabilities_response.dart';
import 'vmware_disk_details_response.dart';

/// Represent the source Vmware VM details.
class const VmwareSourceVmDetailsResponse({
  /// The total size of the disks being migrated in bytes.
  required final pulumi.Input<String> committedStorageBytes,

  /// The disks attached to the source VM.
  required final pulumi.Input<List<VmwareDiskDetailsResponse>> disks,

  /// The firmware type of the source VM.
  required final pulumi.Input<String> firmware,

  /// Information about VM capabilities needed for some Compute Engine features.
  required final pulumi.Input<VmCapabilitiesResponse> vmCapabilitiesInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'committedStorageBytes': committedStorageBytes,
      'disks':
          pulumi.Input.mapInputValue<
            List<VmwareDiskDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) =>
                pulumi.Input.encodeList<
                  VmwareDiskDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'firmware': firmware,
      'vmCapabilitiesInfo':
          pulumi.Input.mapInputValue<
            VmCapabilitiesResponse,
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
        (value) =>
            pulumi.decodeObjectList(value, VmwareDiskDetailsResponse.fromMap),
      ),
      firmware: pulumi.decodeInput(map['firmware'], pulumi.decodeString),
      vmCapabilitiesInfo: pulumi.decodeObjectInput(
        map['vmCapabilitiesInfo'],
        VmCapabilitiesResponse.fromMap,
      ),
    );
  }
}
