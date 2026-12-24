// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getInstanceAttachment.
class const GetInstanceAttachmentResult({
  /// Time the attachment was created in milliseconds since epoch.
  final String? createdAt,

  /// ID of the attached environment.
  final String? environment,

  /// ID of the attachment.
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'environment': ?environment,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      environment: pulumi.decodeOptional(
        map['environment'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
