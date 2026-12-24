// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEnvgroupAttachment.
class const GetEnvgroupAttachmentResult({
  /// The time at which the environment group attachment was created as milliseconds since epoch.
  final String? createdAt,

  /// ID of the attached environment.
  final String? environment,

  /// ID of the environment group.
  final String? environmentGroupId,

  /// ID of the environment group attachment.
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'environment': ?environment,
      'environmentGroupId': ?environmentGroupId,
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
      environmentGroupId: pulumi.decodeOptional(
        map['environmentGroupId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
