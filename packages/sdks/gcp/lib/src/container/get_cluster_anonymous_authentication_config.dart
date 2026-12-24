// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterAnonymousAuthenticationConfig({
  /// Setting this to LIMITED will restrict authentication of anonymous users to health check endpoints only.
  /// Accepted values are:
  /// * ENABLED: Authentication of anonymous users is enabled for all endpoints.
  /// * LIMITED: Anonymous access is only allowed for health check endpoints.
  required final pulumi.Input<String> mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mode': mode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(mode: pulumi.decodeInput(map['mode'], pulumi.decodeString));
  }
}
