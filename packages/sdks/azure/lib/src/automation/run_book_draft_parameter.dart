// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RunBookDraftParameter({
  /// Specifies the default value of the parameter.
  final pulumi.Input<String?>? defaultValue,

  /// The name of the parameter.
  required final pulumi.Input<String> key,

  /// Whether this parameter is mandatory.
  final pulumi.Input<bool?>? mandatory,

  /// Specifies the position of the parameter.
  final pulumi.Input<int?>? position,

  /// Specifies the type of this parameter.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultValue': ?defaultValue,
      'key': key,
      'mandatory': ?mandatory,
      'position': ?position,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultValue: pulumi.decodeOptionalInput(
        map['defaultValue'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      mandatory: pulumi.decodeOptionalInput(
        map['mandatory'],
        pulumi.decodeBool,
      ),
      position: pulumi.decodeOptionalInput(map['position'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
