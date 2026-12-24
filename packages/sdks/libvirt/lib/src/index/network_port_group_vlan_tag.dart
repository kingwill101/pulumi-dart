// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkPortGroupVlanTag({
  /// Sets the identifier for the VLAN tag within the port group.
  required final pulumi.Input<double> id,

  /// Indicates whether the VLAN tag operates in native mode for the port group.
  final pulumi.Input<String?>? nativeMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'nativeMode': ?nativeMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeNumber),
      nativeMode: pulumi.decodeOptionalInput(
        map['nativeMode'],
        pulumi.decodeString,
      ),
    );
  }
}
