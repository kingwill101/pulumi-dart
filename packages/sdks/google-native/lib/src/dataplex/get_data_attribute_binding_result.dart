// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_data_attribute_binding_path_response.dart';

/// Result data returned by getDataAttributeBinding.
class const GetDataAttributeBindingResult({
  /// Optional. List of attributes to be associated with the resource, provided in the form: projects/{project}/locations/{location}/dataTaxonomies/{dataTaxonomy}/attributes/{data_attribute_id}
  final List<String>? attributes,

  /// The time when the DataAttributeBinding was created.
  final String? createTime,

  /// Optional. Description of the DataAttributeBinding.
  final String? description,

  /// Optional. User friendly display name.
  final String? displayName,

  /// This checksum is computed by the server based on the value of other fields, and may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding. Etags must be used when calling the DeleteDataAttributeBinding and the UpdateDataAttributeBinding method.
  final String? etag,

  /// Optional. User-defined labels for the DataAttributeBinding.
  final Map<String, String>? labels,

  /// The relative resource name of the Data Attribute Binding, of the form: projects/{project_number}/locations/{location}/dataAttributeBindings/{data_attribute_binding_id}
  final String? name,

  /// Optional. The list of paths for items within the associated resource (eg. columns and partitions within a table) along with attribute bindings.
  final List<GoogleCloudDataplexV1DataAttributeBindingPathResponse>? paths,

  /// Optional. Immutable. The resource name of the resource that is associated to attributes. Presently, only entity resource is supported in the form: projects/{project}/locations/{location}/lakes/{lake}/zones/{zone}/entities/{entity_id} Must belong in the same project and region as the attribute binding, and there can only exist one active binding for a resource.
  final String? resource,

  /// System generated globally unique ID for the DataAttributeBinding. This ID will be different if the DataAttributeBinding is deleted and re-created with the same name.
  final String? uid,

  /// The time when the DataAttributeBinding was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes': ?attributes,
      'createTime': ?createTime,
      'description': ?description,
      'displayName': ?displayName,
      'etag': ?etag,
      'labels': ?labels,
      'name': ?name,
      'paths': ?switch (paths) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudDataplexV1DataAttributeBindingPathResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resource': ?resource,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptional(
        map['attributes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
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
      paths: pulumi.decodeOptional(
        map['paths'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDataplexV1DataAttributeBindingPathResponse.fromMap,
        ),
      ),
      resource: pulumi.decodeOptional(map['resource'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
