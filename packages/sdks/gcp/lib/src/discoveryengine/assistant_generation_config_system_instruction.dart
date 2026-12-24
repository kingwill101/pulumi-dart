// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AssistantGenerationConfigSystemInstruction({
  /// Additional system instruction that will be added to the default system instruction.
  final pulumi.Input<String?>? additionalSystemInstruction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalSystemInstruction': ?additionalSystemInstruction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalSystemInstruction: pulumi.decodeOptionalInput(
        map['additionalSystemInstruction'],
        pulumi.decodeString,
      ),
    );
  }
}
