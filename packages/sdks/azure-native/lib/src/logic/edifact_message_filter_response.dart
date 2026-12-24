// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Edifact message filter for odata query.
class const EdifactMessageFilterResponse({
  /// The message filter type.
  required final pulumi.Input<String> messageFilterType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'messageFilterType': messageFilterType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      messageFilterType: pulumi.decodeInput(
        map['messageFilterType'],
        pulumi.decodeString,
      ),
    );
  }
}
