// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'validation_message_response.dart';

/// Validation summary object.
class const ValidationSummaryItemResponse({
  /// Validation messages.
  final pulumi.Input<List<ValidationMessageResponse>?>? messages,

  /// Validation status for migration.
  final pulumi.Input<String?>? state,

  /// Validation type.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'messages':
          ?pulumi.Input.mapOptionalInputValue<
            List<ValidationMessageResponse>,
            List<Map<String, dynamic>>
          >(
            messages,
            (value) =>
                pulumi.Input.encodeList<
                  ValidationMessageResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state': ?state,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      messages: pulumi.decodeOptionalInput(
        map['messages'],
        (value) =>
            pulumi.decodeObjectList(value, ValidationMessageResponse.fromMap),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
