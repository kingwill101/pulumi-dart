// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_logging_options_permission_type.dart';

/// Authorization-related information used by Cloud Audit Logging.
class const AuthorizationLoggingOptions({
  /// The type of the permission that was checked.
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
