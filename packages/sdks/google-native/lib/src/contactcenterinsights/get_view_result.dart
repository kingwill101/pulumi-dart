// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getView.
class const GetViewResult({
  /// The time at which this view was created.
  final String? createTime,

  /// The human-readable display name of the view.
  final String? displayName,

  /// Immutable. The resource name of the view. Format: projects/{project}/locations/{location}/views/{view}
  final String? name,

  /// The most recent time at which the view was updated.
  final String? updateTime,

  /// String with specific view properties, must be non-empty.
  final String? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'displayName': ?displayName,
      'name': ?name,
      'updateTime': ?updateTime,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      value: pulumi.decodeOptional(map['value'], pulumi.decodeString),
    );
  }
}
