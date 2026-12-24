// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_response.dart';

/// The object that contains details of encryption used on the workspace.
class const WorkspaceEncryptionParameterResponse({
  /// The type of variable that this is
  final pulumi.Input<String?>? type,

  /// The value which should be used for this field.
  final pulumi.Input<EncryptionResponse?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': ?type,
      'value':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionResponse,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptionalObjectInput(
        map['value'],
        EncryptionResponse.fromMap,
      ),
    );
  }
}
