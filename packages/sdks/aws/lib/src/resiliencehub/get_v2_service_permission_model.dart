// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_v2_service_permission_model_cross_account_role.dart';

class const GetV2ServicePermissionModel({
  /// Cross-account IAM role. See `crossAccountRole` Block below.
  required final pulumi.Input<List<GetV2ServicePermissionModelCrossAccountRole>>
  crossAccountRoles,

  /// Name of the IAM role that Resilience Hub assumes for resource discovery.
  required final pulumi.Input<String> invokerRoleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crossAccountRoles':
          pulumi.Input.mapInputValue<
            List<GetV2ServicePermissionModelCrossAccountRole>,
            List<Map<String, dynamic>>
          >(
            crossAccountRoles,
            (value) =>
                pulumi.Input.encodeList<
                  GetV2ServicePermissionModelCrossAccountRole,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'invokerRoleName': invokerRoleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crossAccountRoles: pulumi.decodeInput(
        map['crossAccountRoles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetV2ServicePermissionModelCrossAccountRole.fromMap,
        ),
      ),
      invokerRoleName: pulumi.decodeInput(
        map['invokerRoleName'],
        pulumi.decodeString,
      ),
    );
  }
}
