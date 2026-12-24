// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RulesEngineRuleActionResponseHeader({
  /// can be set to `Overwrite`, `Append` or `Delete`.
  final pulumi.Input<String?>? headerActionType,

  /// header name (string).
  final pulumi.Input<String?>? headerName,

  /// value name (string).
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headerActionType': ?headerActionType,
      'headerName': ?headerName,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headerActionType: pulumi.decodeOptionalInput(
        map['headerActionType'],
        pulumi.decodeString,
      ),
      headerName: pulumi.decodeOptionalInput(
        map['headerName'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
