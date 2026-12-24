// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getVersion.
class const GetVersionDialogflowV2beta1Result({
  /// The creation time of this version. This field is read-only, i.e., it cannot be set by create and update methods.
  final String? createTime,

  /// Optional. The developer-provided description of this version.
  final String? description,

  /// The unique identifier of this agent version. Supported formats: - `projects//agent/versions/` - `projects//locations//agent/versions/`
  final String? name,

  /// The status of this version. This field is read-only and cannot be set by create and update methods.
  final String? status,

  /// The sequential number of this version. This field is read-only which means it cannot be set by create and update methods.
  final int? versionNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'name': ?name,
      'status': ?status,
      'versionNumber': ?versionNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      versionNumber: pulumi.decodeOptional(
        map['versionNumber'],
        pulumi.decodeInt,
      ),
    );
  }
}
