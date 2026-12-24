// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2_service_permission_model_cross_account_role.dart';

class const V2ServicePermissionModel({
  /// Cross-account IAM role. See `crossAccountRole` Block below.
  final pulumi.Input<List<V2ServicePermissionModelCrossAccountRole>?>?
  crossAccountRoles,

  /// Name of the IAM role that Resilience Hub assumes for resource discovery.
  required final pulumi.Input<String> invokerRoleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crossAccountRoles':
          ?pulumi.Input.mapOptionalInputValue<
            List<V2ServicePermissionModelCrossAccountRole>,
            List<Map<String, dynamic>>
          >(
            crossAccountRoles,
            (value) =>
                pulumi.Input.encodeList<
                  V2ServicePermissionModelCrossAccountRole,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'invokerRoleName': invokerRoleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crossAccountRoles: pulumi.decodeOptionalInput(
        map['crossAccountRoles'],
        (value) => pulumi.decodeObjectList(
          value,
          V2ServicePermissionModelCrossAccountRole.fromMap,
        ),
      ),
      invokerRoleName: pulumi.decodeInput(
        map['invokerRoleName'],
        pulumi.decodeString,
      ),
    );
  }
}
