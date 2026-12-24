// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSearchAllResourcesResult({
  /// The type of this resource.
  required final pulumi.Input<String> assetType,

  /// The create timestamp of this resource, at which the resource was created.
  required final pulumi.Input<String> createTime,

  /// One or more paragraphs of text description of this resource. Maximum length could be up to 1M bytes.
  required final pulumi.Input<String> description,

  /// The display name of this resource.
  required final pulumi.Input<String> displayName,

  /// The folder(s) that this resource belongs to, in the form of `folders/{FOLDER_NUMBER}`. This field is available when the resource belongs to one or more folders.
  required final pulumi.Input<List<String>> folders,

  /// The Cloud KMS CryptoKey names or CryptoKeyVersion names. This field is available only when the resource's Protobuf contains it.
  required final pulumi.Input<List<String>> kmsKeys,

  /// Labels associated with this resource.
  required final pulumi.Input<Map<String, String>> labels,

  /// Location can be `global`, regional like `us-east1`, or zonal like `us-west1-b`.
  required final pulumi.Input<String> location,

  /// The full resource name of this resource.. See [Resource Names](https://cloud.google.com/apis/design/resource_names#full_resource_name) for more information.
  required final pulumi.Input<String> name,

  /// Network tags associated with this resource.
  required final pulumi.Input<List<String>> networkTags,

  /// The organization that this resource belongs to, in the form of `organizations/{ORGANIZATION_NUMBER}`. This field is available when the resource belongs to an organization.
  required final pulumi.Input<String> organization,

  /// The type of this resource's immediate parent, if there is one.
  required final pulumi.Input<String> parentAssetType,

  /// The full resource name of this resource's parent, if it has one.
  required final pulumi.Input<String> parentFullResourceName,

  /// The project that this resource belongs to, in the form of `projects/{project_number}`.
  required final pulumi.Input<String> project,

  /// The state of this resource.
  required final pulumi.Input<String> state,

  /// The last update timestamp of this resource, at which the resource was last modified or deleted.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assetType': assetType,
      'createTime': createTime,
      'description': description,
      'displayName': displayName,
      'folders': folders,
      'kmsKeys': kmsKeys,
      'labels': labels,
      'location': location,
      'name': name,
      'networkTags': networkTags,
      'organization': organization,
      'parentAssetType': parentAssetType,
      'parentFullResourceName': parentFullResourceName,
      'project': project,
      'state': state,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assetType: pulumi.decodeInput(map['assetType'], pulumi.decodeString),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      folders: pulumi.decodeInput(
        map['folders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kmsKeys: pulumi.decodeInput(
        map['kmsKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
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
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
      parentAssetType: pulumi.decodeInput(
        map['parentAssetType'],
        pulumi.decodeString,
      ),
      parentFullResourceName: pulumi.decodeInput(
        map['parentFullResourceName'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
