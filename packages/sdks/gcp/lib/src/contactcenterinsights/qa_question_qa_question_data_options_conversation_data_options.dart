// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const QaQuestionQaQuestionDataOptionsConversationDataOptions({
  /// Whether to include the per turn Dialogflow interaction data in conversation
  /// transcript.
  final pulumi.Input<bool?>? includeDialogflowInteractionData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includeDialogflowInteractionData': ?includeDialogflowInteractionData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includeDialogflowInteractionData: pulumi.decodeOptionalInput(
        map['includeDialogflowInteractionData'],
        pulumi.decodeBool,
      ),
    );
  }
}
