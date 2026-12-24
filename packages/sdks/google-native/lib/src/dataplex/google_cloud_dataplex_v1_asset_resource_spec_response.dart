// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Identifies the cloud resource that is referenced by this asset.
class const GoogleCloudDataplexV1AssetResourceSpecResponse({
  /// Immutable. Relative name of the cloud resource that contains the data that is being managed within a lake. For example: projects/{project_number}/buckets/{bucket_id} projects/{project_number}/datasets/{dataset_id}
  required final pulumi.Input<String> name,

  /// Optional. Determines how read permissions are handled for each asset and their associated tables. Only available to storage buckets assets.
  required final pulumi.Input<String> readAccessMode,

  /// Immutable. Type of resource.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'readAccessMode': readAccessMode,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      readAccessMode: pulumi.decodeInput(
        map['readAccessMode'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
