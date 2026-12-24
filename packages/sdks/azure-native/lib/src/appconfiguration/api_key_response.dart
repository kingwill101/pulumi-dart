// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An API key used for authenticating with a configuration store endpoint.
class const ApiKeyResponse({
  /// A connection string that can be used by supporting clients for authentication.
  required final pulumi.Input<String> connectionString,

  /// The key ID.
  required final pulumi.Input<String> id,

  /// The last time any of the key's properties were modified.
  required final pulumi.Input<String> lastModified,

  /// A name for the key describing its usage.
  required final pulumi.Input<String> name,

  /// Whether this key can only be used for read operations.
  required final pulumi.Input<bool> readOnly,

  /// The value of the key that is used for authentication purposes.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionString': connectionString,
      'id': id,
      'lastModified': lastModified,
      'name': name,
      'readOnly': readOnly,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionString: pulumi.decodeInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      lastModified: pulumi.decodeInput(
        map['lastModified'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      readOnly: pulumi.decodeInput(map['readOnly'], pulumi.decodeBool),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
