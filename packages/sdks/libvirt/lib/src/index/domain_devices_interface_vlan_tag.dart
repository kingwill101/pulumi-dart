// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfaceVlanTag({
  /// Sets the identifier for the VLAN tag.
  required final pulumi.Input<double> id,

  /// Configures whether the VLAN tag operates in native mode.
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
