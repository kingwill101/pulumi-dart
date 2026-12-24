// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkloadIdentityPoolManagedIdentityAttestationRule({
  /// A single workload operating on Google Cloud. For example:
  /// `//compute.googleapis.com/projects/123/uid/zones/us-central1-a/instances/12345678`.
  required final pulumi.Input<String> googleCloudResource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'googleCloudResource': googleCloudResource};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      googleCloudResource: pulumi.decodeInput(
        map['googleCloudResource'],
        pulumi.decodeString,
      ),
    );
  }
}
