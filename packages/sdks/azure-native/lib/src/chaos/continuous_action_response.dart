// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_value_pair_response.dart';

/// Model that represents a continuous action.
class const ContinuousActionResponse({
  /// ISO8601 formatted string that represents a duration.
  required final pulumi.Input<String> duration,

  /// String that represents a Capability URN.
  required final pulumi.Input<String> name,

  /// List of key value pairs.
  required final pulumi.Input<List<KeyValuePairResponse>> parameters,

  /// String that represents a selector.
  required final pulumi.Input<String> selectorId,

  /// Enum that discriminates between action models.
  /// Expected value is 'continuous'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'duration': duration,
      'name': name,
      'parameters':
          pulumi.Input.mapInputValue<
            List<KeyValuePairResponse>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  KeyValuePairResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'selectorId': selectorId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(value, KeyValuePairResponse.fromMap),
      ),
      selectorId: pulumi.decodeInput(map['selectorId'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
