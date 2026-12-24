// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_logging_options_permission_type_compute_beta.dart';

/// This is deprecated and has no effect. Do not use.
class const AuthorizationLoggingOptionsComputeBeta({
  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<AuthorizationLoggingOptionsPermissionTypeComputeBeta?>?
  permissionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'permissionType':
          ?pulumi.Input.mapOptionalInputValue<
            AuthorizationLoggingOptionsPermissionTypeComputeBeta,
            String
          >(permissionType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      permissionType: pulumi.decodeEnumOptionalInput(
        map['permissionType'],
        AuthorizationLoggingOptionsPermissionTypeComputeBeta.fromValue,
      ),
    );
  }
}
