// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZoneSoaRecord({
  /// The email contact for the SOA record.
  required final pulumi.Input<String> email,

  /// The expire time for the SOA record. Defaults to `2419200`.
  final pulumi.Input<int?>? expireTime,

  /// The fully qualified domain name.
  final pulumi.Input<String?>? fqdn,

  /// The domain name of the authoritative name server for the SOA record.
  final pulumi.Input<String?>? hostName,

  /// The minimum Time To Live for the SOA record. By convention, it is used to determine the negative caching duration. Defaults to `300`.
  final pulumi.Input<int?>? minimumTtl,

  /// The refresh time for the SOA record. Defaults to `3600`.
  final pulumi.Input<int?>? refreshTime,

  /// The retry time for the SOA record. Defaults to `300`.
  final pulumi.Input<int?>? retryTime,

  /// The serial number for the SOA record. Defaults to `1`.
  final pulumi.Input<int?>? serialNumber,

  /// A mapping of tags to assign to the Record Set.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The Time To Live of the SOA Record in seconds. Defaults to `3600`.
  final pulumi.Input<int?>? ttl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': email,
      'expireTime': ?expireTime,
      'fqdn': ?fqdn,
      'hostName': ?hostName,
      'minimumTtl': ?minimumTtl,
      'refreshTime': ?refreshTime,
      'retryTime': ?retryTime,
      'serialNumber': ?serialNumber,
      'tags': ?tags,
      'ttl': ?ttl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      expireTime: pulumi.decodeOptionalInput(
        map['expireTime'],
        pulumi.decodeInt,
      ),
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      hostName: pulumi.decodeOptionalInput(
        map['hostName'],
        pulumi.decodeString,
      ),
      minimumTtl: pulumi.decodeOptionalInput(
        map['minimumTtl'],
        pulumi.decodeInt,
      ),
      refreshTime: pulumi.decodeOptionalInput(
        map['refreshTime'],
        pulumi.decodeInt,
      ),
      retryTime: pulumi.decodeOptionalInput(map['retryTime'], pulumi.decodeInt),
      serialNumber: pulumi.decodeOptionalInput(
        map['serialNumber'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeInt),
    );
  }
}
