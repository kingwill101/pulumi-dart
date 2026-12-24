// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines machines types and a rank to which the machines types belong.
class const InstanceSelectionResponse({
  /// Optional. Full machine-type names, e.g. "n1-standard-16".
  required final pulumi.Input<List<String>> machineTypes,

  /// Optional. Preference of this instance selection. Lower number means higher preference. Dataproc will first try to create a VM based on the machine-type with priority rank and fallback to next rank based on availability. Machine types and instance selections with the same priority have the same preference.
  required final pulumi.Input<int> rank,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'machineTypes': machineTypes, 'rank': rank};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      machineTypes: pulumi.decodeInput(
        map['machineTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      rank: pulumi.decodeInput(map['rank'], pulumi.decodeInt),
    );
  }
}
