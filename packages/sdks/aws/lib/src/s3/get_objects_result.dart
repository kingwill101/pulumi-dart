// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getObjects.
class const GetObjectsResult({
  final String? bucket,

  /// List of any keys between `prefix` and the next occurrence of `delimiter` (i.e., similar to subdirectories of the `prefix` "directory"); the list is only returned when you specify `delimiter`
  final List<String>? commonPrefixes,
  final String? delimiter,
  final String? encodingType,
  final bool? fetchOwner,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// List of strings representing object keys
  final List<String>? keys,
  final int? maxKeys,

  /// List of strings representing object owner IDs (see `fetchOwner` above)
  final List<String>? owners,
  final String? prefix,
  final String? region,

  /// If present, indicates that the requester was successfully charged for the request.
  final String? requestCharged,
  final String? requestPayer,
  final String? startAfter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'commonPrefixes': ?commonPrefixes,
      'delimiter': ?delimiter,
      'encodingType': ?encodingType,
      'fetchOwner': ?fetchOwner,
      'id': ?id,
      'keys': ?keys,
      'maxKeys': ?maxKeys,
      'owners': ?owners,
      'prefix': ?prefix,
      'region': ?region,
      'requestCharged': ?requestCharged,
      'requestPayer': ?requestPayer,
      'startAfter': ?startAfter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptional(map['bucket'], pulumi.decodeString),
      commonPrefixes: pulumi.decodeOptional(
        map['commonPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      delimiter: pulumi.decodeOptional(map['delimiter'], pulumi.decodeString),
      encodingType: pulumi.decodeOptional(
        map['encodingType'],
        pulumi.decodeString,
      ),
      fetchOwner: pulumi.decodeOptional(map['fetchOwner'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keys: pulumi.decodeOptional(
        map['keys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxKeys: pulumi.decodeOptional(map['maxKeys'], pulumi.decodeInt),
      owners: pulumi.decodeOptional(
        map['owners'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      prefix: pulumi.decodeOptional(map['prefix'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      requestCharged: pulumi.decodeOptional(
        map['requestCharged'],
        pulumi.decodeString,
      ),
      requestPayer: pulumi.decodeOptional(
        map['requestPayer'],
        pulumi.decodeString,
      ),
      startAfter: pulumi.decodeOptional(map['startAfter'], pulumi.decodeString),
    );
  }
}
