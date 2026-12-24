// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getProject.
class const GetProjectResult({
  final bool? autoCreateNetwork,
  final String? billingAccount,
  final String? deletionPolicy,
  final Map<String, String>? effectiveLabels,
  final String? folderId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final Map<String, String>? labels,
  final String? name,

  /// The numeric identifier of the project.
  final String? number,
  final String? orgId,
  final String? projectId,
  final Map<String, String>? pulumiLabels,
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoCreateNetwork': ?autoCreateNetwork,
      'billingAccount': ?billingAccount,
      'deletionPolicy': ?deletionPolicy,
      'effectiveLabels': ?effectiveLabels,
      'folderId': ?folderId,
      'id': ?id,
      'labels': ?labels,
      'name': ?name,
      'number': ?number,
      'orgId': ?orgId,
      'projectId': ?projectId,
      'pulumiLabels': ?pulumiLabels,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoCreateNetwork: pulumi.decodeOptional(
        map['autoCreateNetwork'],
        pulumi.decodeBool,
      ),
      billingAccount: pulumi.decodeOptional(
        map['billingAccount'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      folderId: pulumi.decodeOptional(map['folderId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      number: pulumi.decodeOptional(map['number'], pulumi.decodeString),
      orgId: pulumi.decodeOptional(map['orgId'], pulumi.decodeString),
      projectId: pulumi.decodeOptional(map['projectId'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
