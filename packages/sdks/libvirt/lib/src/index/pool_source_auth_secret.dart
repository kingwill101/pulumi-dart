// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PoolSourceAuthSecret({
  /// Indicates the intended usage for the authentication secret.
  final pulumi.Input<String?>? usage,

  /// Sets the UUID for the authentication secret tied to the storage source connection.
  final pulumi.Input<String?>? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'usage': ?usage, 'uuid': ?uuid};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      usage: pulumi.decodeOptionalInput(map['usage'], pulumi.decodeString),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
    );
  }
}
