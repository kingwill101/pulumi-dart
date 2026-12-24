// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'script_activity_parameter.dart';

/// Script block of scripts.
class const ScriptActivityScriptBlock({
  /// Array of script parameters. Type: array.
  final pulumi.Input<List<ScriptActivityParameter>?>? parameters,

  /// The query text. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> text,

  /// The type of the query. Please refer to the ScriptType for valid options. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScriptActivityParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  ScriptActivityParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'text': text,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectList(value, ScriptActivityParameter.fromMap),
      ),
      text: pulumi.decodeInput(map['text'], (value) => value),
      type: pulumi.decodeInput(map['type'], (value) => value),
    );
  }
}
