// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Access Control List (ACL) for an iSCSI Target; defines LUN masking policy
class const AclResponse({
  /// iSCSI initiator IQN (iSCSI Qualified Name); example: "iqn.2005-03.org.iscsi:client".
  required final pulumi.Input<String> initiatorIqn,

  /// List of LUN names mapped to the ACL.
  required final pulumi.Input<List<String>> mappedLuns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'initiatorIqn': initiatorIqn,
      'mappedLuns': mappedLuns,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      initiatorIqn: pulumi.decodeInput(
        map['initiatorIqn'],
        pulumi.decodeString,
      ),
      mappedLuns: pulumi.decodeInput(
        map['mappedLuns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
