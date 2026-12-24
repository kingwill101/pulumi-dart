// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_storage_resource_config_new_bucket_autoclass.dart';
import 'cluster_storage_resource_config_new_bucket_hierarchical_namespace.dart';

class const ClusterStorageResourceConfigNewBucket({
  /// Message describing Google Cloud Storage autoclass configuration
  /// Structure is documented below.
  final pulumi.Input<ClusterStorageResourceConfigNewBucketAutoclass?>?
  autoclass,

  /// Name of the Cloud Storage bucket to create.
  required final pulumi.Input<String> bucket,

  /// Message describing Google Cloud Storage hierarchical namespace configuration
  /// Structure is documented below.
  final pulumi.Input<
    ClusterStorageResourceConfigNewBucketHierarchicalNamespace?
  >?
  hierarchicalNamespace,

  /// If set, uses the provided storage class as the bucket's default storage
  /// class.
  /// Possible values:
  /// STANDARD
  /// NEARLINE
  /// COLDLINE
  /// ARCHIVE
  final pulumi.Input<String?>? storageClass,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoclass':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterStorageResourceConfigNewBucketAutoclass,
            Map<String, dynamic>
          >(autoclass, (value) => value.toMap()),
      'bucket': bucket,
      'hierarchicalNamespace':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterStorageResourceConfigNewBucketHierarchicalNamespace,
            Map<String, dynamic>
          >(hierarchicalNamespace, (value) => value.toMap()),
      'storageClass': ?storageClass,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoclass: pulumi.decodeOptionalObjectInput(
        map['autoclass'],
        ClusterStorageResourceConfigNewBucketAutoclass.fromMap,
      ),
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      hierarchicalNamespace: pulumi.decodeOptionalObjectInput(
        map['hierarchicalNamespace'],
        ClusterStorageResourceConfigNewBucketHierarchicalNamespace.fromMap,
      ),
      storageClass: pulumi.decodeOptionalInput(
        map['storageClass'],
        pulumi.decodeString,
      ),
    );
  }
}
