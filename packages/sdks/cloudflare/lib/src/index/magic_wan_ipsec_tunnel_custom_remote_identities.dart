// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MagicWanIpsecTunnelCustomRemoteIdentities({
  /// A custom IKE ID of type FQDN that may be used to identity the IPsec tunnel. The
  /// generated IKE IDs can still be used even if this custom value is specified.
  final pulumi.Input<String?>? fqdnId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fqdnId': ?fqdnId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fqdnId: pulumi.decodeOptionalInput(map['fqdnId'], pulumi.decodeString),
    );
  }
}
