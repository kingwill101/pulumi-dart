// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SecretsStoreSecret resources.
class const SecretsStoreSecretState({
  /// Account Identifier
  final pulumi.Input<String?>? accountId,

  /// Freeform text describing the secret
  final pulumi.Input<String?>? comment,

  /// When the secret was created.
  final pulumi.Input<String?>? created,

  /// When the secret was modified.
  final pulumi.Input<String?>? modified,

  /// The name of the secret
  final pulumi.Input<String?>? name,

  /// The list of services that can use this secret, or null when the secret inherits its store's scopes. Set it to null in a patch to inherit again. An empty list lets no service use the secret. Explicit scopes must be listed in alphabetical order.
  final pulumi.Input<List<String>?>? scopes,

  /// Available values: "pending", "active", "deleted".
  final pulumi.Input<String?>? status,

  /// Store Identifier
  final pulumi.Input<String?>? storeId,

  /// The value of the secret. Maximum 64 KiB (65,536 bytes). Note that this is 'write only' - no API response will provide this value, it is only used to create/modify secrets.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'comment': ?comment,
      'created': ?created,
      'modified': ?modified,
      'name': ?name,
      'scopes': ?scopes,
      'status': ?status,
      'storeId': ?storeId,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
      modified: pulumi.decodeOptionalInput(
        map['modified'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      storeId: pulumi.decodeOptionalInput(map['storeId'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
