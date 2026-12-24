// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_horizondb_get_horizon_db_parameter_group_args_doc}
/// Arguments for getHorizonDbParameterGroup.
/// {@endtemplate}
/// {@macro pulumi_horizondb_get_horizon_db_parameter_group_args_doc}
class const GetHorizonDbParameterGroupArgs({
  /// The name of the HorizonDB parameter group.
  required final pulumi.Input<String> parameterGroupName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameterGroupName': parameterGroupName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameterGroupName: pulumi.decodeInput(
        map['parameterGroupName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
