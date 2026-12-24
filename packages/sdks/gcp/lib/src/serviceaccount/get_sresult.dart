// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_saccount.dart';

/// Result data returned by getS.
class const GetSResult({
  /// A list of all retrieved service accounts. Structure is defined below.
  final List<GetSAccount>? accounts,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? prefix,
  final String? project,
  final String? regex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accounts': ?switch (accounts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSAccount, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'prefix': ?prefix,
      'project': ?project,
      'regex': ?regex,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accounts: pulumi.decodeOptional(
        map['accounts'],
        (value) => pulumi.decodeObjectList(value, GetSAccount.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      prefix: pulumi.decodeOptional(map['prefix'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      regex: pulumi.decodeOptional(map['regex'], pulumi.decodeString),
    );
  }
}
