// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkforcePoolProviderKeyKeyData({
  /// (Output)
  /// The format of the key.
  final pulumi.Input<String?>? format,

  /// (Output)
  /// The key data. The format of the key is represented by the format field.
  final pulumi.Input<String?>? key,

  /// The specifications for the key.
  /// Possible values are: `RSA_2048`, `RSA_3072`, `RSA_4096`.
  required final pulumi.Input<String> keySpec,

  /// (Output)
  /// Latest timestamp when this key is valid. Attempts to use this key after this time will fail.
  /// Only present if the key data represents a X.509 certificate.
  /// Uses RFC 3339, where generated output will always be Z-normalized and uses 0, 3, 6 or 9 fractional digits.
  /// Offsets other than "Z" are also accepted.
  /// Examples: "2014-10-02T15:01:23Z", "2014-10-02T15:01:23.045123456Z" or "2014-10-02T15:01:23+05:30".
  final pulumi.Input<String?>? notAfterTime,

  /// (Output)
  /// Earliest timestamp when this key is valid. Attempts to use this key before this time will fail.
  /// Only present if the key data represents a X.509 certificate.
  /// Uses RFC 3339, where generated output will always be Z-normalized and uses 0, 3, 6 or 9 fractional digits.
  /// Offsets other than "Z" are also accepted.
  /// Examples: "2014-10-02T15:01:23Z", "2014-10-02T15:01:23.045123456Z" or "2014-10-02T15:01:23+05:30".
  final pulumi.Input<String?>? notBeforeTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'format': ?format,
      'key': ?key,
      'keySpec': keySpec,
      'notAfterTime': ?notAfterTime,
      'notBeforeTime': ?notBeforeTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      format: pulumi.decodeOptionalInput(map['format'], pulumi.decodeString),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      keySpec: pulumi.decodeInput(map['keySpec'], pulumi.decodeString),
      notAfterTime: pulumi.decodeOptionalInput(
        map['notAfterTime'],
        pulumi.decodeString,
      ),
      notBeforeTime: pulumi.decodeOptionalInput(
        map['notBeforeTime'],
        pulumi.decodeString,
      ),
    );
  }
}
