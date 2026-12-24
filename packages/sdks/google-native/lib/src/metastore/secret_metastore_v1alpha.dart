// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A securely stored value.
class const SecretMetastoreV1alpha({
  /// The relative resource name of a Secret Manager secret version, in the following form:projects/{project_number}/secrets/{secret_id}/versions/{version_id}.
  final pulumi.Input<String?>? cloudSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cloudSecret': ?cloudSecret};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudSecret: pulumi.decodeOptionalInput(
        map['cloudSecret'],
        pulumi.decodeString,
      ),
    );
  }
}
