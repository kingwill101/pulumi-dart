// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'drive_bit_locker_key_response.dart';

/// Result data returned by listBitLockerKey.
class const ListBitLockerKeyResult({
  /// drive status
  final List<DriveBitLockerKeyResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DriveBitLockerKeyResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptional(
        map['value'],
        (value) =>
            pulumi.decodeObjectList(value, DriveBitLockerKeyResponse.fromMap),
      ),
    );
  }
}
