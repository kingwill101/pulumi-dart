// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managedops_get_managed_op_args_doc}
/// Arguments for getManagedOp.
/// {@endtemplate}
/// {@macro pulumi_managedops_get_managed_op_args_doc}
class const GetManagedOpArgs({
  /// Name of the resource.
  required final pulumi.Input<String> managedOpsName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'managedOpsName': managedOpsName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedOpsName: pulumi.decodeInput(
        map['managedOpsName'],
        pulumi.decodeString,
      ),
    );
  }
}
