// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorCapacityProvisionedCapacity({
  /// Number of microcontroller units (MCUs) allocated to each connector worker. Valid values: `1`, `2`, `4`, `8`. The default value is `1`.
  final pulumi.Input<int?>? mcuCount,

  /// Number of workers that are allocated to the connector.
  required final pulumi.Input<int> workerCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mcuCount': ?mcuCount, 'workerCount': workerCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mcuCount: pulumi.decodeOptionalInput(map['mcuCount'], pulumi.decodeInt),
      workerCount: pulumi.decodeInput(map['workerCount'], pulumi.decodeInt),
    );
  }
}
