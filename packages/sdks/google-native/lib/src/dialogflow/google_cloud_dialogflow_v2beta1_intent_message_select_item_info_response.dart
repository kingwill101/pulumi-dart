// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Additional info about the select item for when it is triggered in a dialog.
class const GoogleCloudDialogflowV2beta1IntentMessageSelectItemInfoResponse({
  /// A unique key that will be sent back to the agent if this response is given.
  required final pulumi.Input<String> key,

  /// Optional. A list of synonyms that can also be used to trigger this item in dialog.
  required final pulumi.Input<List<String>> synonyms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key': key, 'synonyms': synonyms};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      synonyms: pulumi.decodeInput(
        map['synonyms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
