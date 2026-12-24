// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a part of a training phrase.
class const GoogleCloudDialogflowCxV3beta1IntentTrainingPhrasePart({
  /// The parameter used to annotate this part of the training phrase. This field is required for annotated parts of the training phrase.
  final pulumi.Input<String?>? parameterId,

  /// The text for this part.
  required final pulumi.Input<String> text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'parameterId': ?parameterId, 'text': text};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameterId: pulumi.decodeOptionalInput(
        map['parameterId'],
        pulumi.decodeString,
      ),
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
    );
  }
}
