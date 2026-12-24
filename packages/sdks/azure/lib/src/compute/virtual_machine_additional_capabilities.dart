// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualMachineAdditionalCapabilities({
  /// Should Ultra SSD disk be enabled for this Virtual Machine? Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Azure Ultra Disk Storage is only available in a region that support availability zones and can only enabled on the following VM series: `ESv3`, `DSv3`, `FSv3`, `LSv2`, `M` and `Mv2`. For more information see the `Azure Ultra Disk Storage` [product documentation](https://docs.microsoft.com/azure/virtual-machines/windows/disks-enable-ultra-ssd).
  required final pulumi.Input<bool> ultraSsdEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ultraSsdEnabled': ultraSsdEnabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ultraSsdEnabled: pulumi.decodeInput(
        map['ultraSsdEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
