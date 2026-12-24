// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The participant profile property reference.
class const ParticipantProfilePropertyReferenceResponse({
  /// The source interaction property that maps to the target profile property.
  required final pulumi.Input<String> interactionPropertyName,

  /// The target profile property that maps to the source interaction property.
  required final pulumi.Input<String> profilePropertyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'interactionPropertyName': interactionPropertyName,
      'profilePropertyName': profilePropertyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interactionPropertyName: pulumi.decodeInput(
        map['interactionPropertyName'],
        pulumi.decodeString,
      ),
      profilePropertyName: pulumi.decodeInput(
        map['profilePropertyName'],
        pulumi.decodeString,
      ),
    );
  }
}
