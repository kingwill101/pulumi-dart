// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CompanionAgentCesToolSpecParameterOverride({
  /// The key of the context reference in ingested context references.
  required final pulumi.Input<String> contextReferenceKey,

  /// The path into the JSON object of the latest content ingested under `contextReferenceKey` (e.g. `email` or `user.email`). If omitted, the entire content under `contextReferenceKey` is used.
  /// If the path cannot be resolved when the tool is called, the value predicted by the model is used (or omitted if the model did not predict it).
  final pulumi.Input<String?>? fieldPath,

  /// The name of the tool input parameter to override, as defined in the tool's input schema. For example, `userEmail`.
  required final pulumi.Input<String> parameterName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contextReferenceKey': contextReferenceKey,
      'fieldPath': ?fieldPath,
      'parameterName': parameterName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contextReferenceKey: pulumi.decodeInput(
        map['contextReferenceKey'],
        pulumi.decodeString,
      ),
      fieldPath: pulumi.decodeOptionalInput(
        map['fieldPath'],
        pulumi.decodeString,
      ),
      parameterName: pulumi.decodeInput(
        map['parameterName'],
        pulumi.decodeString,
      ),
    );
  }
}
