// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about a VM from which a formula is to be created.
class const FormulaPropertiesFromVmResponse({
  /// The identifier of the VM from which a formula is to be created.
  final pulumi.Input<String?>? labVmId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'labVmId': ?labVmId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labVmId: pulumi.decodeOptionalInput(map['labVmId'], pulumi.decodeString),
    );
  }
}
