// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LogTransformerTransformerConfigCopyValueEntry({
  /// Specifies whether to overwrite the value if the destination key already exists. Defaults to `false`.
  /// * `renameTo` - (Required) Specifies the new name of the key.
  final pulumi.Input<bool?>? overwriteIfExists,

  /// Specifies the key to modify.
  required final pulumi.Input<String> source,

  /// Specifies the key to move to.
  required final pulumi.Input<String> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'overwriteIfExists': ?overwriteIfExists,
      'source': source,
      'target': target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      overwriteIfExists: pulumi.decodeOptionalInput(
        map['overwriteIfExists'],
        pulumi.decodeBool,
      ),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
    );
  }
}
