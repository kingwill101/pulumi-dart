// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesChannelTargetVirtIo({
  /// This field configures the name of the VirtIO channel target.
  final pulumi.Input<String?>? name,

  /// This field sets the state of the VirtIO channel target, indicating if it is enabled or disabled.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'state': ?state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
