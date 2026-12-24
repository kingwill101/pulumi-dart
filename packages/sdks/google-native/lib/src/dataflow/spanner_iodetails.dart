// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata for a Spanner connector used by the job.
class const SpannerIODetails({
  /// DatabaseId accessed in the connection.
  final pulumi.Input<String?>? databaseId,

  /// InstanceId accessed in the connection.
  final pulumi.Input<String?>? instanceId,

  /// ProjectId accessed in the connection.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseId': ?databaseId,
      'instanceId': ?instanceId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseId: pulumi.decodeOptionalInput(
        map['databaseId'],
        pulumi.decodeString,
      ),
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
