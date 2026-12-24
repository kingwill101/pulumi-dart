// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkloadIdentityPoolNamespaceOwnerService({
  /// (Output)
  /// The service agent principal subject, e.g.
  /// `serviceAccount:service-1234@gcp-sa-gkehub.iam.gserviceaccount.com`.
  final pulumi.Input<String?>? principalSubject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'principalSubject': ?principalSubject};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalSubject: pulumi.decodeOptionalInput(
        map['principalSubject'],
        pulumi.decodeString,
      ),
    );
  }
}
