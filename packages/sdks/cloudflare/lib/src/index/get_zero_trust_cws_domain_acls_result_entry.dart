// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustCwsDomainAclsResultEntry({
  /// Per-domain decision overriding the parent ACL's defaultAction
  /// Available values: "ALLOW", "BLOCK".
  required final pulumi.Input<String> action,

  /// Hostname or domain pattern, capped at 255 UTF-8 bytes
  required final pulumi.Input<String> domain,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': action, 'domain': domain};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
    );
  }
}
