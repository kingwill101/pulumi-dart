// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// KeyPolicy assigned to the storage account.
class const KeyPolicyResponse({
  /// The key expiration period in days.
  required final pulumi.Input<int> keyExpirationPeriodInDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyExpirationPeriodInDays': keyExpirationPeriodInDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyExpirationPeriodInDays: pulumi.decodeInput(
        map['keyExpirationPeriodInDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
