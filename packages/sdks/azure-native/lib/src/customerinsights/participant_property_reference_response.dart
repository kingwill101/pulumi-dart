// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The participant property reference.
class const ParticipantPropertyReferenceResponse({
  /// The source property that maps to the target property.
  required final pulumi.Input<String> sourcePropertyName,

  /// The target property that maps to the source property.
  required final pulumi.Input<String> targetPropertyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourcePropertyName': sourcePropertyName,
      'targetPropertyName': targetPropertyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourcePropertyName: pulumi.decodeInput(
        map['sourcePropertyName'],
        pulumi.decodeString,
      ),
      targetPropertyName: pulumi.decodeInput(
        map['targetPropertyName'],
        pulumi.decodeString,
      ),
    );
  }
}
