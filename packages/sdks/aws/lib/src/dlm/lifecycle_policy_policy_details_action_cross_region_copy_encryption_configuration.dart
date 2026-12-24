// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LifecyclePolicyPolicyDetailsActionCrossRegionCopyEncryptionConfiguration({
  final pulumi.Input<String?>? cmkArn,
  final pulumi.Input<bool?>? encrypted,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cmkArn': ?cmkArn, 'encrypted': ?encrypted};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cmkArn: pulumi.decodeOptionalInput(map['cmkArn'], pulumi.decodeString),
      encrypted: pulumi.decodeOptionalInput(
        map['encrypted'],
        pulumi.decodeBool,
      ),
    );
  }
}
