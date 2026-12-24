// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterClusterConfigSecurityConfigIdentityConfig({
  /// The end user to service account mappings
  /// in a service account based multi-tenant cluster
  ///
  /// - - -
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
