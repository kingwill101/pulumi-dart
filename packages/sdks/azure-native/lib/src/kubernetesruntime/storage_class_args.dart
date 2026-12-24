import 'package:pulumi/pulumi.dart' as pulumi;

import 'blob_storage_class_type_properties.dart';
import 'native_storage_class_type_properties.dart';
import 'nfs_storage_class_type_properties.dart';
import 'rwx_storage_class_type_properties.dart';
import 'smb_storage_class_type_properties.dart';

/// {@template pulumi_kubernetesruntime_storage_class_args_doc}
/// The set of arguments for StorageClass.
/// {@endtemplate}
/// {@macro pulumi_kubernetesruntime_storage_class_args_doc}
class const StorageClassArgs({
  /// The access mode: [ReadWriteOnce, ReadWriteMany] or [ReadWriteOnce]
  final pulumi.Input<List<dynamic>?>? accessModes,

  /// Volume can be expanded or not
  final pulumi.Input<dynamic>? allowVolumeExpansion,

  /// Allow single data node failure
  final pulumi.Input<dynamic>? dataResilience,

  /// Failover speed: NA, Slow, Fast
  final pulumi.Input<dynamic>? failoverSpeed,

  /// Limitations of the storage class
  final pulumi.Input<List<String>?>? limitations,

  /// Additional mount options
  final pulumi.Input<List<String>?>? mountOptions,

  /// Performance tier
  final pulumi.Input<dynamic>? performance,

  /// Selection priority when multiple storage classes meet the criteria. 0: Highest, -1: Never use
  final pulumi.Input<double?>? priority,

  /// Provisioner name
  final pulumi.Input<String?>? provisioner,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,

  /// The name of the the storage class
  final pulumi.Input<String?>? storageClassName,

  /// Properties of the StorageClass
  required final pulumi.Input<dynamic> typeProperties,

  /// Binding mode of volumes: Immediate, WaitForFirstConsumer
  final pulumi.Input<dynamic>? volumeBindingMode,
}) {
  /// Typed view of [typeProperties].
  pulumi.Output<StorageClassArgsTypePropertiesUnion> get typePropertiesValue =>
      pulumi.decodeUnionInput<StorageClassArgsTypePropertiesUnion>(
        typeProperties,
        StorageClassArgsTypePropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessModes': ?accessModes,
      'allowVolumeExpansion': ?allowVolumeExpansion,
      'dataResilience': ?dataResilience,
      'failoverSpeed': ?failoverSpeed,
      'limitations': ?limitations,
      'mountOptions': ?mountOptions,
      'performance': ?performance,
      'priority': ?priority,
      'provisioner': ?provisioner,
      'resourceUri': resourceUri,
      'storageClassName': ?storageClassName,
      'typeProperties': typeProperties,
      'volumeBindingMode': ?volumeBindingMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessModes: pulumi.decodeOptionalInput(
        map['accessModes'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      allowVolumeExpansion: pulumi.decodeOptionalInput(
        map['allowVolumeExpansion'],
        (value) => value,
      ),
      dataResilience: pulumi.decodeOptionalInput(
        map['dataResilience'],
        (value) => value,
      ),
      failoverSpeed: pulumi.decodeOptionalInput(
        map['failoverSpeed'],
        (value) => value,
      ),
      limitations: pulumi.decodeOptionalInput(
        map['limitations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mountOptions: pulumi.decodeOptionalInput(
        map['mountOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      performance: pulumi.decodeOptionalInput(
        map['performance'],
        (value) => value,
      ),
      priority: pulumi.decodeOptionalInput(
        map['priority'],
        pulumi.decodeNumber,
      ),
      provisioner: pulumi.decodeOptionalInput(
        map['provisioner'],
        pulumi.decodeString,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
      storageClassName: pulumi.decodeOptionalInput(
        map['storageClassName'],
        pulumi.decodeString,
      ),
      typeProperties: pulumi.decodeInput(
        map['typeProperties'],
        (value) => value,
      ),
      volumeBindingMode: pulumi.decodeOptionalInput(
        map['volumeBindingMode'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class StorageClassArgsTypePropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    StorageClassArgsTypePropertiesUnion item => item,
    BlobStorageClassTypeProperties item =>
      StorageClassArgsTypePropertiesUnionAsBlobStorageClassTypeProperties(item),
    NfsStorageClassTypeProperties item =>
      StorageClassArgsTypePropertiesUnionAsNfsStorageClassTypeProperties(item),
    NativeStorageClassTypeProperties item =>
      StorageClassArgsTypePropertiesUnionAsNativeStorageClassTypeProperties(
        item,
      ),
    RwxStorageClassTypeProperties item =>
      StorageClassArgsTypePropertiesUnionAsRwxStorageClassTypeProperties(item),
    SmbStorageClassTypeProperties item =>
      StorageClassArgsTypePropertiesUnionAsSmbStorageClassTypeProperties(item),
    Map map => pulumi.decodeObject(
      map,
      StorageClassArgsTypePropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid StorageClassArgsTypePropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Blob' =>
      StorageClassArgsTypePropertiesUnionAsBlobStorageClassTypeProperties(
        BlobStorageClassTypeProperties.fromMap(map),
      ),
    'NFS' => StorageClassArgsTypePropertiesUnionAsNfsStorageClassTypeProperties(
      NfsStorageClassTypeProperties.fromMap(map),
    ),
    'Native' =>
      StorageClassArgsTypePropertiesUnionAsNativeStorageClassTypeProperties(
        NativeStorageClassTypeProperties.fromMap(map),
      ),
    'RWX' => StorageClassArgsTypePropertiesUnionAsRwxStorageClassTypeProperties(
      RwxStorageClassTypeProperties.fromMap(map),
    ),
    'SMB' => StorageClassArgsTypePropertiesUnionAsSmbStorageClassTypeProperties(
      SmbStorageClassTypeProperties.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown StorageClassArgsTypePropertiesUnion discriminator',
    ),
  };
}

final class const StorageClassArgsTypePropertiesUnionAsBlobStorageClassTypeProperties(
  final BlobStorageClassTypeProperties value,
) extends StorageClassArgsTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Blob', ...value.toMap()};
}

final class const StorageClassArgsTypePropertiesUnionAsNfsStorageClassTypeProperties(
  final NfsStorageClassTypeProperties value,
) extends StorageClassArgsTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'NFS', ...value.toMap()};
}

final class const StorageClassArgsTypePropertiesUnionAsNativeStorageClassTypeProperties(
  final NativeStorageClassTypeProperties value,
) extends StorageClassArgsTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Native', ...value.toMap()};
}

final class const StorageClassArgsTypePropertiesUnionAsRwxStorageClassTypeProperties(
  final RwxStorageClassTypeProperties value,
) extends StorageClassArgsTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'RWX', ...value.toMap()};
}

final class const StorageClassArgsTypePropertiesUnionAsSmbStorageClassTypeProperties(
  final SmbStorageClassTypeProperties value,
) extends StorageClassArgsTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SMB', ...value.toMap()};
}
