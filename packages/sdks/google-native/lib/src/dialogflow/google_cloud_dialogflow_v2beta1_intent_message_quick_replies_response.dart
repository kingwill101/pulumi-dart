// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The quick replies response message.
class const GoogleCloudDialogflowV2beta1IntentMessageQuickRepliesResponse({
  /// Optional. The collection of quick replies.
  required final pulumi.Input<List<String>> quickReplies,

  /// Optional. The title of the collection of quick replies.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'quickReplies': quickReplies, 'title': title};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      quickReplies: pulumi.decodeInput(
        map['quickReplies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
