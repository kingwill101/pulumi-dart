// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains information about SSH certificate public key data.
class const ContainerServiceSshPublicKeyResponse({
  /// Certificate public key used to authenticate with VMs through SSH. The certificate must be in PEM format with or without headers.
  required final pulumi.Input<String> keyData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyData': keyData};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyData: pulumi.decodeInput(map['keyData'], pulumi.decodeString),
    );
  }
}
