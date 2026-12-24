// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterClientCertificateThumbprint({
  /// Does the Client Certificate have Admin Access to the cluster? Non-admin clients can only perform read only operations on the cluster.
  required final pulumi.Input<bool> isAdmin,

  /// The Thumbprint associated with the Client Certificate.
  required final pulumi.Input<String> thumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'isAdmin': isAdmin, 'thumbprint': thumbprint};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isAdmin: pulumi.decodeInput(map['isAdmin'], pulumi.decodeBool),
      thumbprint: pulumi.decodeInput(map['thumbprint'], pulumi.decodeString),
    );
  }
}
