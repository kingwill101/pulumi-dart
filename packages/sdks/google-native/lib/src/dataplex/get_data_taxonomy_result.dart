// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDataTaxonomy.
class const GetDataTaxonomyResult({
  /// The number of attributes in the DataTaxonomy.
  final int? attributeCount,

  /// The number of classes in the DataTaxonomy.
  final int? classCount,

  /// The time when the DataTaxonomy was created.
  final String? createTime,

  /// Optional. Description of the DataTaxonomy.
  final String? description,

  /// Optional. User friendly display name.
  final String? displayName,

  /// This checksum is computed by the server based on the value of other fields, and may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding.
  final String? etag,

  /// Optional. User-defined labels for the DataTaxonomy.
  final Map<String, String>? labels,

  /// The relative resource name of the DataTaxonomy, of the form: projects/{project_number}/locations/{location_id}/dataTaxonomies/{data_taxonomy_id}.
  final String? name,

  /// System generated globally unique ID for the dataTaxonomy. This ID will be different if the DataTaxonomy is deleted and re-created with the same name.
  final String? uid,

  /// The time when the DataTaxonomy was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeCount': ?attributeCount,
      'classCount': ?classCount,
      'createTime': ?createTime,
      'description': ?description,
      'displayName': ?displayName,
      'etag': ?etag,
      'labels': ?labels,
      'name': ?name,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeCount: pulumi.decodeOptional(
        map['attributeCount'],
        pulumi.decodeInt,
      ),
      classCount: pulumi.decodeOptional(map['classCount'], pulumi.decodeInt),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
