// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents an incident label
class const IncidentLabel({
  /// The name of the label
  required final pulumi.Input<String> labelName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'labelName': labelName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labelName: pulumi.decodeInput(map['labelName'], pulumi.decodeString),
    );
  }
}
