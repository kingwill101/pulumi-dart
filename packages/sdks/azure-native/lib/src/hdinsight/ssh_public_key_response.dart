// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The SSH public key for the cluster nodes.
class const SshPublicKeyResponse({
  /// The certificate for SSH.
  final pulumi.Input<String?>? certificateData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'certificateData': ?certificateData};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateData: pulumi.decodeOptionalInput(
        map['certificateData'],
        pulumi.decodeString,
      ),
    );
  }
}
