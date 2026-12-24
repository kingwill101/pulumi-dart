// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceTaskSpecContainerSpecMountTmpfsOptions({
  /// The permission mode for the tmpfs mount in an integer
  final pulumi.Input<int?>? mode,

  /// The size for the tmpfs mount in bytes
  final pulumi.Input<int?>? sizeBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mode': ?mode, 'sizeBytes': ?sizeBytes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeInt),
      sizeBytes: pulumi.decodeOptionalInput(map['sizeBytes'], pulumi.decodeInt),
    );
  }
}
