// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Instruction step details, to be displayed in the Instructions steps section in the connector's page in Sentinel Portal.
class const InstructionStepDetailsResponse({
  /// Gets or sets the instruction type parameters settings.
  required final pulumi.Input<dynamic> parameters,

  /// Gets or sets the instruction type name.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'parameters': parameters, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeInput(map['parameters'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
