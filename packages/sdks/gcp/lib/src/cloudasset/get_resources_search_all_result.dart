// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetResourcesSearchAllResult({
  /// Additional searchable attributes of this resource. Informational only. The exact set of attributes is subject to change. For example: project id, DNS name etc.
  required final pulumi.Input<List<String>> additionalAttributes,

  /// The type of this resource.
  required final pulumi.Input<String> assetType,

  /// One or more paragraphs of text description of this resource. Maximum length could be up to 1M bytes.
  required final pulumi.Input<String> description,

  /// The display name of this resource.
  required final pulumi.Input<String> displayName,

  /// Labels associated with this resource.
  required final pulumi.Input<Map<String, String>> labels,

  /// Location can be `global`, regional like `us-east1`, or zonal like `us-west1-b`.
  required final pulumi.Input<String> location,

  /// The full resource name. See [Resource Names](https://cloud.google.com/apis/design/resource_names#full_resource_name) for more information.
  required final pulumi.Input<String> name,

  /// Network tags associated with this resource.
  required final pulumi.Input<List<String>> networkTags,

  /// The project that this resource belongs to, in the form of `projects/{project_number}`.
  required final pulumi.Input<String> project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalAttributes': additionalAttributes,
      'assetType': assetType,
      'description': description,
      'displayName': displayName,
      'labels': labels,
      'location': location,
      'name': name,
      'networkTags': networkTags,
      'project': project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalAttributes: pulumi.decodeInput(
        map['additionalAttributes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      assetType: pulumi.decodeInput(map['assetType'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkTags: pulumi.decodeInput(
        map['networkTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
    );
  }
}
