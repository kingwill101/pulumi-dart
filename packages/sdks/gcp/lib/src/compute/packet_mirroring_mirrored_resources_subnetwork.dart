// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PacketMirroringMirroredResourcesSubnetwork({
  /// The URL of the subnetwork where this rule should be active.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'url': url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(url: pulumi.decodeInput(map['url'], pulumi.decodeString));
  }
}
