// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_logging_options_permission_type_gameservices_v1beta.dart';

/// Authorization-related information used by Cloud Audit Logging.
class const AuthorizationLoggingOptionsGameservicesV1beta({
  /// The type of the permission that was checked.
  final pulumi.Input<
    AuthorizationLoggingOptionsPermissionTypeGameservicesV1beta?
  >?
  permissionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'permissionType':
          ?pulumi.Input.mapOptionalInputValue<
            AuthorizationLoggingOptionsPermissionTypeGameservicesV1beta,
            String
          >(permissionType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      permissionType: pulumi.decodeEnumOptionalInput(
        map['permissionType'],
        AuthorizationLoggingOptionsPermissionTypeGameservicesV1beta.fromValue,
      ),
    );
  }
}
