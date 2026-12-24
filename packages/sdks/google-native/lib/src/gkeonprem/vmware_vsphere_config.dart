// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_vsphere_tag.dart';

/// VmwareVsphereConfig represents configuration for the VMware VCenter for node pool.
class const VmwareVsphereConfig({
  /// The name of the vCenter datastore. Inherited from the user cluster.
  final pulumi.Input<String?>? datastore,

  /// Vsphere host groups to apply to all VMs in the node pool
  final pulumi.Input<List<String>?>? hostGroups,

  /// Tags to apply to VMs.
  final pulumi.Input<List<VmwareVsphereTag>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datastore': ?datastore,
      'hostGroups': ?hostGroups,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<VmwareVsphereTag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<VmwareVsphereTag, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datastore: pulumi.decodeOptionalInput(
        map['datastore'],
        pulumi.decodeString,
      ),
      hostGroups: pulumi.decodeOptionalInput(
        map['hostGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, VmwareVsphereTag.fromMap),
      ),
    );
  }
}
