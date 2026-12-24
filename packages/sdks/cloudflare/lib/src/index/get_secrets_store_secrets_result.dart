// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSecretsStoreSecretsResult({
  /// Freeform text describing the secret.
  required final pulumi.Input<String> comment,

  /// When the secret was created.
  required final pulumi.Input<String> created,

  /// Secret identifier tag.
  required final pulumi.Input<String> id,

  /// When the secret was modified.
  required final pulumi.Input<String> modified,

  /// The name of the secret.
  required final pulumi.Input<String> name,

  /// The list of services that can use this secret, or null when the secret inherits its store's scopes. Set it to null in a patch to inherit again. An empty list lets no service use the secret.
  required final pulumi.Input<List<String>> scopes,

  /// Available values: "pending", "active", "deleted".
  required final pulumi.Input<String> status,

  /// Store Identifier.
  required final pulumi.Input<String> storeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': comment,
      'created': created,
      'id': id,
      'modified': modified,
      'name': name,
      'scopes': scopes,
      'status': status,
      'storeId': storeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeInput(map['comment'], pulumi.decodeString),
      created: pulumi.decodeInput(map['created'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      modified: pulumi.decodeInput(map['modified'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      storeId: pulumi.decodeInput(map['storeId'], pulumi.decodeString),
    );
  }
}
