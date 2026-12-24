// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMagicTransitSiteLansResultRemoteSubnet({
  /// A valid CIDR notation representing an IP range.
  required final pulumi.Input<String> localAliasPrefix,

  /// A valid CIDR notation representing an IP range.
  required final pulumi.Input<String> remotePrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'localAliasPrefix': localAliasPrefix,
      'remotePrefix': remotePrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      localAliasPrefix: pulumi.decodeInput(
        map['localAliasPrefix'],
        pulumi.decodeString,
      ),
      remotePrefix: pulumi.decodeInput(
        map['remotePrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
