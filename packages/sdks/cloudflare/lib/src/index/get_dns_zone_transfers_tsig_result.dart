// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDnsZoneTransfersTsig.
class const GetDnsZoneTransfersTsigResult({
  final String? accountId,

  /// TSIG algorithm.
  final String? algo,

  /// The ID of this resource.
  final String? id,

  /// TSIG key name.
  final String? name,

  /// TSIG secret.
  final String? secret,
  final String? tsigId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'algo': ?algo,
      'id': ?id,
      'name': ?name,
      'secret': ?secret,
      'tsigId': ?tsigId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      algo: pulumi.decodeOptional(map['algo'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      secret: pulumi.decodeOptional(map['secret'], pulumi.decodeString),
      tsigId: pulumi.decodeOptional(map['tsigId'], pulumi.decodeString),
    );
  }
}
