// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_vsphere_tag_response.dart';

/// VmwareVsphereConfig represents configuration for the VMware VCenter for node pool.
class const VmwareVsphereConfigResponse({
  /// The name of the vCenter datastore. Inherited from the user cluster.
  required final pulumi.Input<String> datastore,

  /// Vsphere host groups to apply to all VMs in the node pool
  required final pulumi.Input<List<String>> hostGroups,

  /// Tags to apply to VMs.
  required final pulumi.Input<List<VmwareVsphereTagResponse>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datastore': datastore,
      'hostGroups': hostGroups,
      'tags':
          pulumi.Input.mapInputValue<
            List<VmwareVsphereTagResponse>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<
                  VmwareVsphereTagResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datastore: pulumi.decodeInput(map['datastore'], pulumi.decodeString),
      hostGroups: pulumi.decodeInput(
        map['hostGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) =>
            pulumi.decodeObjectList(value, VmwareVsphereTagResponse.fromMap),
      ),
    );
  }
}
