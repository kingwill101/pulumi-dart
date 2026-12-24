// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PacketMirroringMirroredResourceInfoInstanceInfoComputeBeta({
  /// Resource URL to the virtual machine instance which is being mirrored.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'url': ?url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
