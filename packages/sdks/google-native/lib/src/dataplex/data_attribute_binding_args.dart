// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_data_attribute_binding_path.dart';

/// {@template pulumi_dataplex_v1_data_attribute_binding_args_doc}
/// The set of arguments for DataAttributeBinding.
/// {@endtemplate}
/// {@macro pulumi_dataplex_v1_data_attribute_binding_args_doc}
class const DataAttributeBindingArgs({
  /// Optional. List of attributes to be associated with the resource, provided in the form: projects/{project}/locations/{location}/dataTaxonomies/{dataTaxonomy}/attributes/{data_attribute_id}
  final pulumi.Input<List<String>?>? attributes,

  /// Required. DataAttributeBinding identifier. * Must contain only lowercase letters, numbers and hyphens. * Must start with a letter. * Must be between 1-63 characters. * Must end with a number or a letter. * Must be unique within the Location.
  required final pulumi.Input<String> dataAttributeBindingId,

  /// Optional. Description of the DataAttributeBinding.
  final pulumi.Input<String?>? description,

  /// Optional. User friendly display name.
  final pulumi.Input<String?>? displayName,

  /// This checksum is computed by the server based on the value of other fields, and may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding. Etags must be used when calling the DeleteDataAttributeBinding and the UpdateDataAttributeBinding method.
  final pulumi.Input<String?>? etag,

  /// Optional. User-defined labels for the DataAttributeBinding.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Optional. The list of paths for items within the associated resource (eg. columns and partitions within a table) along with attribute bindings.
  final pulumi.Input<List<GoogleCloudDataplexV1DataAttributeBindingPath>?>?
  paths,
  final pulumi.Input<String?>? project,

  /// Optional. Immutable. The resource name of the resource that is associated to attributes. Presently, only entity resource is supported in the form: projects/{project}/locations/{location}/lakes/{lake}/zones/{zone}/entities/{entity_id} Must belong in the same project and region as the attribute binding, and there can only exist one active binding for a resource.
  final pulumi.Input<String?>? resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes': ?attributes,
      'dataAttributeBindingId': dataAttributeBindingId,
      'description': ?description,
      'displayName': ?displayName,
      'etag': ?etag,
      'labels': ?labels,
      'location': ?location,
      'paths':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDataplexV1DataAttributeBindingPath>,
            List<Map<String, dynamic>>
          >(
            paths,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDataplexV1DataAttributeBindingPath,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
      'resource': ?resource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dataAttributeBindingId: pulumi.decodeInput(
        map['dataAttributeBindingId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      paths: pulumi.decodeOptionalInput(
        map['paths'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDataplexV1DataAttributeBindingPath.fromMap,
        ),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      resource: pulumi.decodeOptionalInput(
        map['resource'],
        pulumi.decodeString,
      ),
    );
  }
}
