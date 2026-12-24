// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Identity related configuration, including service account based secure multi-tenancy user mappings.
class const IdentityConfigResponse({
  /// Map of user to service account.
  required final pulumi.Input<Map<String, String>> userServiceAccountMapping,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'userServiceAccountMapping': userServiceAccountMapping,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      userServiceAccountMapping: pulumi.decodeInput(
        map['userServiceAccountMapping'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
