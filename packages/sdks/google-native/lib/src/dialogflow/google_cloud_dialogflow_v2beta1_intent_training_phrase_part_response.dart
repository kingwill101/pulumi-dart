// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a part of a training phrase.
class const GoogleCloudDialogflowV2beta1IntentTrainingPhrasePartResponse({
  /// Optional. The parameter name for the value extracted from the annotated part of the example. This field is required for annotated parts of the training phrase.
  required final pulumi.Input<String> alias,

  /// Optional. The entity type name prefixed with `@`. This field is required for annotated parts of the training phrase.
  required final pulumi.Input<String> entityType,

  /// The text for this part.
  required final pulumi.Input<String> text,

  /// Optional. Indicates whether the text was manually annotated. This field is set to true when the Dialogflow Console is used to manually annotate the part. When creating an annotated part with the API, you must set this to true.
  required final pulumi.Input<bool> userDefined,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': alias,
      'entityType': entityType,
      'text': text,
      'userDefined': userDefined,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeInput(map['alias'], pulumi.decodeString),
      entityType: pulumi.decodeInput(map['entityType'], pulumi.decodeString),
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
      userDefined: pulumi.decodeInput(map['userDefined'], pulumi.decodeBool),
    );
  }
}
