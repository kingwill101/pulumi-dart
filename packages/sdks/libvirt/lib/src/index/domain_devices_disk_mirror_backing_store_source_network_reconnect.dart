// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesDiskMirrorBackingStoreSourceNetworkReconnect({
  /// Sets the delay duration before attempting to reconnect to a network storage source after a failure.
  required final pulumi.Input<String> delay,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'delay': delay};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(delay: pulumi.decodeInput(map['delay'], pulumi.decodeString));
  }
}
