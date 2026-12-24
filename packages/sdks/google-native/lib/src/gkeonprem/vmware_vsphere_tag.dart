// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VmwareVsphereTag describes a vSphere tag to be placed on VMs in the node pool. For more information, see https://docs.vmware.com/en/VMware-vSphere/7.0/com.vmware.vsphere.vcenterhost.doc/GUID-E8E854DD-AA97-4E0C-8419-CE84F93C4058.html
class const VmwareVsphereTag({
  /// The Vsphere tag category.
  final pulumi.Input<String?>? category,

  /// The Vsphere tag name.
  final pulumi.Input<String?>? tag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'category': ?category, 'tag': ?tag};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeOptionalInput(
        map['category'],
        pulumi.decodeString,
      ),
      tag: pulumi.decodeOptionalInput(map['tag'], pulumi.decodeString),
    );
  }
}
