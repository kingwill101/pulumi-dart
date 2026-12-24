// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This is deprecated and has no effect. Do not use.
class const AuthorizationLoggingOptionsResponseComputeBeta({
  /// This is deprecated and has no effect. Do not use.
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
