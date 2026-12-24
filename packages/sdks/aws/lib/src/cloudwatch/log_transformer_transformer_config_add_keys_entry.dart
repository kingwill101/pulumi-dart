// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LogTransformerTransformerConfigAddKeysEntry({
  /// Specifies the key with the value that will be converted to a different type.
  required final pulumi.Input<String> key,

  /// Specifies whether to overwrite the value if the destination key already exists. Defaults to `false`.
  /// * `renameTo` - (Required) Specifies the new name of the key.
  final pulumi.Input<bool?>? overwriteIfExists,

  /// Specifies the value of the new entry to be added to the log event.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': key,
      'overwriteIfExists': ?overwriteIfExists,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      overwriteIfExists: pulumi.decodeOptionalInput(
        map['overwriteIfExists'],
        pulumi.decodeBool,
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
