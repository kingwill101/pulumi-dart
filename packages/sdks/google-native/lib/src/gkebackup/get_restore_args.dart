// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_gkebackup_v1_get_restore_args_doc}
/// Arguments for getRestore.
/// {@endtemplate}
/// {@macro pulumi_gkebackup_v1_get_restore_args_doc}
class const GetRestoreArgs({
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> restoreId,
  required final pulumi.Input<String> restorePlanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'restoreId': restoreId,
      'restorePlanId': restorePlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      restoreId: pulumi.decodeInput(map['restoreId'], pulumi.decodeString),
      restorePlanId: pulumi.decodeInput(
        map['restorePlanId'],
        pulumi.decodeString,
      ),
    );
  }
}
