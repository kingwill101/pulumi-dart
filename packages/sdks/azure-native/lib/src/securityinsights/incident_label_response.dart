// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents an incident label
class const IncidentLabelResponse({
  /// The name of the label
  required final pulumi.Input<String> labelName,

  /// The type of the label
  required final pulumi.Input<String> labelType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'labelName': labelName, 'labelType': labelType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labelName: pulumi.decodeInput(map['labelName'], pulumi.decodeString),
      labelType: pulumi.decodeInput(map['labelType'], pulumi.decodeString),
    );
  }
}
