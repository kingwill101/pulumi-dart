// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getView.
class const GetViewResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Date time when view was last modified.
  final String? changed,

  /// Date time when view was created.
  final String? created,

  /// View definition.
  final String? definition,

  /// Localized display name for the view.
  final Map<String, String>? displayName,

  /// Resource ID.
  final String? id,

  /// Resource name.
  final String? name,

  /// the hub name.
  final String? tenantId,

  /// Resource type.
  final String? type,

  /// the user ID.
  final String? userId,

  /// Name of the view.
  final String? viewName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'changed': ?changed,
      'created': ?created,
      'definition': ?definition,
      'displayName': ?displayName,
      'id': ?id,
      'name': ?name,
      'tenantId': ?tenantId,
      'type': ?type,
      'userId': ?userId,
      'viewName': ?viewName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      changed: pulumi.decodeOptional(map['changed'], pulumi.decodeString),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      definition: pulumi.decodeOptional(map['definition'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      userId: pulumi.decodeOptional(map['userId'], pulumi.decodeString),
      viewName: pulumi.decodeOptional(map['viewName'], pulumi.decodeString),
    );
  }
}
