// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DistributionTrustedSignerItem({
  /// AWS account ID or `self`
  final pulumi.Input<String?>? awsAccountNumber,

  /// Set of active CloudFront key pairs associated with the signer account
  final pulumi.Input<List<String>?>? keyPairIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsAccountNumber': ?awsAccountNumber,
      'keyPairIds': ?keyPairIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsAccountNumber: pulumi.decodeOptionalInput(
        map['awsAccountNumber'],
        pulumi.decodeString,
      ),
      keyPairIds: pulumi.decodeOptionalInput(
        map['keyPairIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
