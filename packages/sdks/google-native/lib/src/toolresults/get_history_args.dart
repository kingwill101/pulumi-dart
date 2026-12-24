// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_toolresults_v1beta3_get_history_args_doc}
/// Arguments for getHistory.
/// {@endtemplate}
/// {@macro pulumi_toolresults_v1beta3_get_history_args_doc}
class const GetHistoryArgs({
  required final pulumi.Input<String> historyId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'historyId': historyId, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      historyId: pulumi.decodeInput(map['historyId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
