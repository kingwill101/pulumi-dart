// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entitlement_privileged_access_gcp_iam_access.dart';

class const EntitlementPrivilegedAccess({
  /// GcpIamAccess represents IAM based access control on a GCP resource. Refer to https://cloud.google.com/iam/docs to understand more about IAM.
  /// Structure is documented below.
  required final pulumi.Input<EntitlementPrivilegedAccessGcpIamAccess>
  gcpIamAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcpIamAccess':
          pulumi.Input.mapInputValue<
            EntitlementPrivilegedAccessGcpIamAccess,
            Map<String, dynamic>
          >(gcpIamAccess, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcpIamAccess: pulumi.decodeObjectInput(
        map['gcpIamAccess'],
        EntitlementPrivilegedAccessGcpIamAccess.fromMap,
      ),
    );
  }
}
