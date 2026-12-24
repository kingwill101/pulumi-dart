// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkloadIdentityPoolAttestationRule({
  /// A single workload operating on Google Cloud. For example:
  /// '//run.googleapis.com/projects/123/type/Service/*'.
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
