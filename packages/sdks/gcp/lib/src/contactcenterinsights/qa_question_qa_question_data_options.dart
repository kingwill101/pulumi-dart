// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'qa_question_qa_question_data_options_conversation_data_options.dart';

class const QaQuestionQaQuestionDataOptions({
  /// Options for configuring what metadata is included in the conversation data
  /// used in QAI and Discovery Engine.
  /// Structure is documented below.
  final pulumi.Input<QaQuestionQaQuestionDataOptionsConversationDataOptions?>?
  conversationDataOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conversationDataOptions':
          ?pulumi.Input.mapOptionalInputValue<
            QaQuestionQaQuestionDataOptionsConversationDataOptions,
            Map<String, dynamic>
          >(conversationDataOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conversationDataOptions: pulumi.decodeOptionalObjectInput(
        map['conversationDataOptions'],
        QaQuestionQaQuestionDataOptionsConversationDataOptions.fromMap,
      ),
    );
  }
}
