// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_orbital_get_l2_connection_args_doc}
/// Arguments for getL2Connection.
/// {@endtemplate}
/// {@macro pulumi_orbital_get_l2_connection_args_doc}
class const GetL2ConnectionArgs({
  /// L2 Connection name.
  required final pulumi.Input<String> l2ConnectionName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'l2ConnectionName': l2ConnectionName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      l2ConnectionName: pulumi.decodeInput(
        map['l2ConnectionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
