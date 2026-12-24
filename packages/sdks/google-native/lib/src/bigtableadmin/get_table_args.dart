// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_bigtableadmin_v2_get_table_args_doc}
/// Arguments for getTable.
/// {@endtemplate}
/// {@macro pulumi_bigtableadmin_v2_get_table_args_doc}
class const GetTableArgs({
  required final pulumi.Input<String> instanceId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> tableId,
  final pulumi.Input<String?>? view,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceId': instanceId,
      'project': ?project,
      'tableId': tableId,
      'view': ?view,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      tableId: pulumi.decodeInput(map['tableId'], pulumi.decodeString),
      view: pulumi.decodeOptionalInput(map['view'], pulumi.decodeString),
    );
  }
}
