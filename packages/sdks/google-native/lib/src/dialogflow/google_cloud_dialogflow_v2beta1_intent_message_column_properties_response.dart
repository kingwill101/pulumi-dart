// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Column properties for TableCard.
class const GoogleCloudDialogflowV2beta1IntentMessageColumnPropertiesResponse({
  /// Column heading.
  required final pulumi.Input<String> header,

  /// Optional. Defines text alignment for all cells in this column.
  required final pulumi.Input<String> horizontalAlignment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'header': header,
      'horizontalAlignment': horizontalAlignment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      header: pulumi.decodeInput(map['header'], pulumi.decodeString),
      horizontalAlignment: pulumi.decodeInput(
        map['horizontalAlignment'],
        pulumi.decodeString,
      ),
    );
  }
}
