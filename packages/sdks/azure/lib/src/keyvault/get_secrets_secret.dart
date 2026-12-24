// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSecretsSecret({
  /// Whether this secret is enabled.
  required final pulumi.Input<bool> enabled,

  /// The ID of this secret.
  required final pulumi.Input<String> id,

  /// The name of secret.
  required final pulumi.Input<String> name,

  /// The tags of this secret.
  required final pulumi.Input<Map<String, String>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'id': id,
      'name': name,
      'tags': tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
