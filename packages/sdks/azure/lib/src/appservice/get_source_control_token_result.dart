// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSourceControlToken.
class const GetSourceControlTokenResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The GitHub Token value.
  final String? token,
  final String? tokenSecret,
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'token': ?token,
      'tokenSecret': ?tokenSecret,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      token: pulumi.decodeOptional(map['token'], pulumi.decodeString),
      tokenSecret: pulumi.decodeOptional(
        map['tokenSecret'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
