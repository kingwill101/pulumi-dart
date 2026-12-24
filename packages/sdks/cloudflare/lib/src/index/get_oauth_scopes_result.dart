// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetOauthScopesResult({
  /// Category for grouping scopes in the UI.
  required final pulumi.Input<String> category,

  /// The scope label to use in the scopes array when creating or updating an OAuth client.
  required final pulumi.Input<String> id,

  /// Human-readable name of the OAuth scope.
  required final pulumi.Input<String> name,

  /// The underlying resource scopes (Bach scopes) that define which resources this OAuth scope can act upon.
  required final pulumi.Input<List<String>> scopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': category,
      'id': id,
      'name': name,
      'scopes': scopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
