// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMagicWanIpsecTunnelIpsecTunnelPskMetadata({
  /// The date and time the tunnel was last modified.
  required final pulumi.Input<String> lastGeneratedOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'lastGeneratedOn': lastGeneratedOn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastGeneratedOn: pulumi.decodeInput(
        map['lastGeneratedOn'],
        pulumi.decodeString,
      ),
    );
  }
}
