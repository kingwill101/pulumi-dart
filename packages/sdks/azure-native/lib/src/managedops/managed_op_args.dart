// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_ops_properties.dart';

/// {@template pulumi_managedops_managed_op_args_doc}
/// The set of arguments for ManagedOp.
/// {@endtemplate}
/// {@macro pulumi_managedops_managed_op_args_doc}
class const ManagedOpArgs({
  /// Name of the resource.
  final pulumi.Input<String?>? managedOpsName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<ManagedOpsProperties?>? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedOpsName': ?managedOpsName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedOpsProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedOpsName: pulumi.decodeOptionalInput(
        map['managedOpsName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ManagedOpsProperties.fromMap,
      ),
    );
  }
}
