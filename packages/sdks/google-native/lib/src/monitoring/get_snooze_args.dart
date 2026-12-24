// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitoring_v3_get_snooze_args_doc}
/// Arguments for getSnooze.
/// {@endtemplate}
/// {@macro pulumi_monitoring_v3_get_snooze_args_doc}
class const GetSnoozeArgs({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> snoozeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project, 'snoozeId': snoozeId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      snoozeId: pulumi.decodeInput(map['snoozeId'], pulumi.decodeString),
    );
  }
}
