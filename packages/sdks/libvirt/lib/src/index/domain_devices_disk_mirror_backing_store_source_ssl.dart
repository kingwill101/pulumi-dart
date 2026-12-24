// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesDiskMirrorBackingStoreSourceSsl({
  /// Specifies the verification level of the SSL connections for the backing store.
  required final pulumi.Input<String> verify,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'verify': verify};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(verify: pulumi.decodeInput(map['verify'], pulumi.decodeString));
  }
}
