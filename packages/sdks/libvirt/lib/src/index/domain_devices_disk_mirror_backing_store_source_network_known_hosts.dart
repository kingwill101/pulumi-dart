// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesDiskMirrorBackingStoreSourceNetworkKnownHosts({
  /// Specifies the path to the file containing known hosts for the network storage.
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'path': path};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(path: pulumi.decodeInput(map['path'], pulumi.decodeString));
  }
}
