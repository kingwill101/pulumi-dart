// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMetastoreServiceHiveMetastoreConfigKerberosConfigKeytab({
  /// The relative resource name of a Secret Manager secret version, in the following form:
  ///
  /// "projects/{projectNumber}/secrets/{secret_id}/versions/{version_id}".
  required final pulumi.Input<String> cloudSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cloudSecret': cloudSecret};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudSecret: pulumi.decodeInput(map['cloudSecret'], pulumi.decodeString),
    );
  }
}
