// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An SOA record.
class const SoaRecordResponse({
  /// The email contact for this SOA record.
  final pulumi.Input<String?>? email,

  /// The expire time for this SOA record.
  final pulumi.Input<double?>? expireTime,

  /// The domain name of the authoritative name server for this SOA record.
  final pulumi.Input<String?>? host,

  /// The minimum value for this SOA record. By convention this is used to determine the negative caching duration.
  final pulumi.Input<double?>? minimumTtl,

  /// The refresh value for this SOA record.
  final pulumi.Input<double?>? refreshTime,

  /// The retry time for this SOA record.
  final pulumi.Input<double?>? retryTime,

  /// The serial number for this SOA record.
  final pulumi.Input<double?>? serialNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': ?email,
      'expireTime': ?expireTime,
      'host': ?host,
      'minimumTtl': ?minimumTtl,
      'refreshTime': ?refreshTime,
      'retryTime': ?retryTime,
      'serialNumber': ?serialNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      expireTime: pulumi.decodeOptionalInput(
        map['expireTime'],
        pulumi.decodeNumber,
      ),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      minimumTtl: pulumi.decodeOptionalInput(
        map['minimumTtl'],
        pulumi.decodeNumber,
      ),
      refreshTime: pulumi.decodeOptionalInput(
        map['refreshTime'],
        pulumi.decodeNumber,
      ),
      retryTime: pulumi.decodeOptionalInput(
        map['retryTime'],
        pulumi.decodeNumber,
      ),
      serialNumber: pulumi.decodeOptionalInput(
        map['serialNumber'],
        pulumi.decodeNumber,
      ),
    );
  }
}
