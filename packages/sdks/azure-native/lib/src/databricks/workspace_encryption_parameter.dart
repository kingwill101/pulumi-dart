// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption.dart';

/// The object that contains details of encryption used on the workspace.
class const WorkspaceEncryptionParameter({
  /// The type of variable that this is
  final pulumi.Input<dynamic>? type,

  /// The value which should be used for this field.
  final pulumi.Input<Encryption?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': ?type,
      'value':
          ?pulumi.Input.mapOptionalInputValue<Encryption, Map<String, dynamic>>(
            value,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
      value: pulumi.decodeOptionalObjectInput(map['value'], Encryption.fromMap),
    );
  }
}
