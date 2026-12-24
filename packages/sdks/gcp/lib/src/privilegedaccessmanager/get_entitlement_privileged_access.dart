// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_entitlement_privileged_access_gcp_iam_access.dart';

class const GetEntitlementPrivilegedAccess({
  /// GcpIamAccess represents IAM based access control on a GCP resource. Refer to https://cloud.google.com/iam/docs to understand more about IAM.
  required final pulumi.Input<List<GetEntitlementPrivilegedAccessGcpIamAccess>>
  gcpIamAccesses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcpIamAccesses':
          pulumi.Input.mapInputValue<
            List<GetEntitlementPrivilegedAccessGcpIamAccess>,
            List<Map<String, dynamic>>
          >(
            gcpIamAccesses,
            (value) =>
                pulumi.Input.encodeList<
                  GetEntitlementPrivilegedAccessGcpIamAccess,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcpIamAccesses: pulumi.decodeInput(
        map['gcpIamAccesses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEntitlementPrivilegedAccessGcpIamAccess.fromMap,
        ),
      ),
    );
  }
}
