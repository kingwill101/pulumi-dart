// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2PolicyOrchestratorForFolderOrchestrationStatePreviousIterationStateErrorDetail({
  /// (Output)
  /// A URL/resource name that uniquely identifies the type of the serialized protocol buffer message
  final pulumi.Input<String?>? typeUrl,

  /// (Output)
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'typeUrl': ?typeUrl, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      typeUrl: pulumi.decodeOptionalInput(map['typeUrl'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
