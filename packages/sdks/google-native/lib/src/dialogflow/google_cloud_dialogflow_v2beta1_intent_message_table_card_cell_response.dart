import 'package:pulumi/pulumi.dart' as pulumi;

/// Cell of TableCardRow.
class const GoogleCloudDialogflowV2beta1IntentMessageTableCardCellResponse({
  /// Text in this cell.
  required final pulumi.Input<String> text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'text': text};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(text: pulumi.decodeInput(map['text'], pulumi.decodeString));
  }
}
