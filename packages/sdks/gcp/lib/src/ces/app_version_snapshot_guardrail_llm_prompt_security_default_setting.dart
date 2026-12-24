// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotGuardrailLlmPromptSecurityDefaultSetting({
  /// (Output)
  /// The default prompt template used by the system.
  /// This field is for display purposes to show the user what prompt
  /// the system uses by default. It is OUTPUT_ONLY.
  final pulumi.Input<String?>? defaultPromptTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'defaultPromptTemplate': ?defaultPromptTemplate};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultPromptTemplate: pulumi.decodeOptionalInput(
        map['defaultPromptTemplate'],
        pulumi.decodeString,
      ),
    );
  }
}
