// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of SseKmsEncryptedObjects
class const SseKmsEncryptedObjectsResponse({
  /// Specifies whether Amazon S3 replicates objects created with server-side encryption using an AWS KMS key stored in AWS Key Management Service.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'status': ?status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
