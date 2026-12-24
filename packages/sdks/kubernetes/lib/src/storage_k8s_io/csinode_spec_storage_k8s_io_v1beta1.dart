// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'csinode_driver_storage_k8s_io_v1beta1.dart';

/// CSINodeSpec holds information about the specification of all CSI drivers installed on a node
class const CSINodeSpecStorageK8sIoV1beta1({
  /// drivers is a list of information of all CSI Drivers existing on a node. If all drivers in the list are uninstalled, this can become empty.
  required final pulumi.Input<List<CSINodeDriverStorageK8sIoV1beta1>> drivers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'drivers':
          pulumi.Input.mapInputValue<
            List<CSINodeDriverStorageK8sIoV1beta1>,
            List<Map<String, dynamic>>
          >(
            drivers,
            (value) =>
                pulumi.Input.encodeList<
                  CSINodeDriverStorageK8sIoV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      drivers: pulumi.decodeInput(
        map['drivers'],
        (value) => pulumi.decodeObjectList(
          value,
          CSINodeDriverStorageK8sIoV1beta1.fromMap,
        ),
      ),
    );
  }
}
