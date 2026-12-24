// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_logging_options_permission_type_compute_v1.dart';

/// This is deprecated and has no effect. Do not use.
class const AuthorizationLoggingOptionsComputeV1({
  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<AuthorizationLoggingOptionsPermissionTypeComputeV1?>?
  permissionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'permissionType':
          ?pulumi.Input.mapOptionalInputValue<
            AuthorizationLoggingOptionsPermissionTypeComputeV1,
            String
          >(permissionType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      permissionType: pulumi.decodeEnumOptionalInput(
        map['permissionType'],
        AuthorizationLoggingOptionsPermissionTypeComputeV1.fromValue,
      ),
    );
  }
}
