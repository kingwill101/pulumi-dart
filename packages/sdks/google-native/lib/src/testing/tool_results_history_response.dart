// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a tool results history resource.
class const ToolResultsHistoryResponse({
  /// A tool results history ID.
  required final pulumi.Input<String> historyId,

  /// The cloud project that owns the tool results history.
  required final pulumi.Input<String> project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'historyId': historyId, 'project': project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      historyId: pulumi.decodeInput(map['historyId'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
    );
  }
}
