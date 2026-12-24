// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesDiskMirrorBackingStoreSourceNetworkAuthSecret({
  /// Sets the type of secret used for iSCSI authentication.
  final pulumi.Input<String?>? type,

  /// Defines the usage context for the iSCSI authentication secret.
  final pulumi.Input<String?>? usage,

  /// Specifies the UUID of the iSCSI authentication secret.
  final pulumi.Input<String?>? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': ?type, 'usage': ?usage, 'uuid': ?uuid};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      usage: pulumi.decodeOptionalInput(map['usage'], pulumi.decodeString),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
    );
  }
}
