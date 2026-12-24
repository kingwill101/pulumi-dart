// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_logging_options_permission_type.dart';

/// This is deprecated and has no effect. Do not use.
class const AuthorizationLoggingOptions({
  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<AuthorizationLoggingOptionsPermissionType?>?
  permissionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'permissionType':
          ?pulumi.Input.mapOptionalInputValue<
            AuthorizationLoggingOptionsPermissionType,
            String
          >(permissionType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      permissionType: pulumi.decodeEnumOptionalInput(
        map['permissionType'],
        AuthorizationLoggingOptionsPermissionType.fromValue,
      ),
    );
  }
}
