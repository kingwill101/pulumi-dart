// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MultitenantDistributionActiveTrustedKeyGroupItem({
  /// ID of the key group that contains the public keys.
  final pulumi.Input<String?>? keyGroupId,

  /// Set of active CloudFront key pairs associated with the signer that can be used to verify the signatures of signed URLs and signed cookies.
  final pulumi.Input<List<String>?>? keyPairIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyGroupId': ?keyGroupId,
      'keyPairIds': ?keyPairIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyGroupId: pulumi.decodeOptionalInput(
        map['keyGroupId'],
        pulumi.decodeString,
      ),
      keyPairIds: pulumi.decodeOptionalInput(
        map['keyPairIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
