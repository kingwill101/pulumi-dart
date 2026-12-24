// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'csinode_driver.dart';

/// CSINodeSpec holds information about the specification of all CSI drivers installed on a node
class const CSINodeSpec({
  /// drivers is a list of information of all CSI Drivers existing on a node. If all drivers in the list are uninstalled, this can become empty.
  required final pulumi.Input<List<CSINodeDriver>> drivers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'drivers':
          pulumi.Input.mapInputValue<
            List<CSINodeDriver>,
            List<Map<String, dynamic>>
          >(
            drivers,
            (value) =>
                pulumi.Input.encodeList<CSINodeDriver, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      drivers: pulumi.decodeInput(
        map['drivers'],
        (value) => pulumi.decodeObjectList(value, CSINodeDriver.fromMap),
      ),
    );
  }
}
