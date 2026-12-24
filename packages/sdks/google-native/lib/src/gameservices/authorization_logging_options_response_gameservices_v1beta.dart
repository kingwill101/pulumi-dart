// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Authorization-related information used by Cloud Audit Logging.
class const AuthorizationLoggingOptionsResponseGameservicesV1beta({
  /// The type of the permission that was checked.
  required final pulumi.Input<String> permissionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'permissionType': permissionType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      permissionType: pulumi.decodeInput(
        map['permissionType'],
        pulumi.decodeString,
      ),
    );
  }
}
