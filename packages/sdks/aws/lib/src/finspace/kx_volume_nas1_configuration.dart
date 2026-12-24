// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KxVolumeNas1Configuration({
  /// Size of the network attached storage.
  required final pulumi.Input<int> size,

  /// Type of the network attached storage.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'size': size, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      size: pulumi.decodeInput(map['size'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
