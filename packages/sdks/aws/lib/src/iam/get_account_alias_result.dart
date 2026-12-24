// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAccountAlias.
class const GetAccountAliasResult({
  /// Alias associated with the AWS account.
  final String? accountAlias,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountAlias': ?accountAlias, 'id': ?id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountAlias: pulumi.decodeOptional(
        map['accountAlias'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
    );
  }
}
