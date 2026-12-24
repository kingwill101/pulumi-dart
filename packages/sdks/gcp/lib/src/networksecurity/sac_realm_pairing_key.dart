// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SacRealmPairingKey({
  /// (Output)
  /// Timestamp in UTC of when this resource is considered expired. It expires 7 days after creation.
  final pulumi.Input<String?>? expireTime,

  /// (Output)
  /// Key value.
  final pulumi.Input<String?>? key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'expireTime': ?expireTime, 'key': ?key};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expireTime: pulumi.decodeOptionalInput(
        map['expireTime'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
    );
  }
}
