// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_storage_resource_bucket.dart';
import 'cluster_storage_resource_config.dart';
import 'cluster_storage_resource_filestore.dart';
import 'cluster_storage_resource_lustre.dart';

class const ClusterStorageResource({
  /// (Output)
  /// Name of the bucket.
  final pulumi.Input<List<ClusterStorageResourceBucket>?>? buckets,

  /// Describes how a storage resource should be initialized. Each storage resource
  /// can either be imported from an existing Google Cloud resource or initialized
  /// when the cluster is created.
  /// Structure is documented below.
  required final pulumi.Input<ClusterStorageResourceConfig> config,

  /// (Output)
  /// A reference to a [Filestore](https://cloud.google.com/filestore) instance.
  /// Structure is documented below.
  final pulumi.Input<List<ClusterStorageResourceFilestore>?>? filestores,

  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> id,

  /// (Output)
  /// A reference to a [Managed
  /// Lustre](https://cloud.google.com/products/managed-lustre) instance.
  /// Structure is documented below.
  ///
  ///
  /// &lt;a name="nestedStorageResourcesBucket"&gt;&lt;/a&gt;The `bucket` block contains:
  final pulumi.Input<List<ClusterStorageResourceLustre>?>? lustres,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buckets':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterStorageResourceBucket>,
            List<Map<String, dynamic>>
          >(
            buckets,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterStorageResourceBucket,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'config':
          pulumi.Input.mapInputValue<
            ClusterStorageResourceConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'filestores':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterStorageResourceFilestore>,
            List<Map<String, dynamic>>
          >(
            filestores,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterStorageResourceFilestore,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'lustres':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterStorageResourceLustre>,
            List<Map<String, dynamic>>
          >(
            lustres,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterStorageResourceLustre,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buckets: pulumi.decodeOptionalInput(
        map['buckets'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterStorageResourceBucket.fromMap,
        ),
      ),
      config: pulumi.decodeObjectInput(
        map['config'],
        ClusterStorageResourceConfig.fromMap,
      ),
      filestores: pulumi.decodeOptionalInput(
        map['filestores'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterStorageResourceFilestore.fromMap,
        ),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      lustres: pulumi.decodeOptionalInput(
        map['lustres'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterStorageResourceLustre.fromMap,
        ),
      ),
    );
  }
}
