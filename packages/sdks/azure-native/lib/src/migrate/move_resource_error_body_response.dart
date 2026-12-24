// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An error response from the Azure Migrate service.
class const MoveResourceErrorBodyResponse({
  /// An identifier for the error. Codes are invariant and are intended to be consumed programmatically.
  required final pulumi.Input<String> code,

  /// A list of additional details about the error.
  required final pulumi.Input<List<MoveResourceErrorBodyResponse>> details,

  /// A message describing the error, intended to be suitable for display in a user interface.
  required final pulumi.Input<String> message,

  /// The target of the particular error. For example, the name of the property in error.
  required final pulumi.Input<String> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'details':
          pulumi.Input.mapInputValue<
            List<MoveResourceErrorBodyResponse>,
            List<Map<String, dynamic>>
          >(
            details,
            (value) =>
                pulumi.Input.encodeList<
                  MoveResourceErrorBodyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'message': message,
      'target': target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      details: pulumi.decodeInput(
        map['details'],
        (value) => pulumi.decodeObjectList(
          value,
          MoveResourceErrorBodyResponse.fromMap,
        ),
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
    );
  }
}
