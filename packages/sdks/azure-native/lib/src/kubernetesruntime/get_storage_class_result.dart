import 'package:pulumi/pulumi.dart' as pulumi;

import 'blob_storage_class_type_properties_response.dart';
import 'native_storage_class_type_properties_response.dart';
import 'nfs_storage_class_type_properties_response.dart';
import 'rwx_storage_class_type_properties_response.dart';
import 'smb_storage_class_type_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getStorageClass.
class const GetStorageClassResult({
  /// The access mode: [ReadWriteOnce, ReadWriteMany] or [ReadWriteOnce]
  final List<String>? accessModes,

  /// Volume can be expanded or not
  final String? allowVolumeExpansion,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Allow single data node failure
  final String? dataResilience,

  /// Failover speed: NA, Slow, Fast
  final String? failoverSpeed,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Limitations of the storage class
  final List<String>? limitations,

  /// Additional mount options
  final List<String>? mountOptions,

  /// The name of the resource
  final String? name,

  /// Performance tier
  final String? performance,

  /// Selection priority when multiple storage classes meet the criteria. 0: Highest, -1: Never use
  final double? priority,

  /// Provisioner name
  final String? provisioner,

  /// Resource provision state
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Properties of the StorageClass
  final dynamic typeProperties,

  /// Binding mode of volumes: Immediate, WaitForFirstConsumer
  final String? volumeBindingMode,
}) {
  /// Typed view of [typeProperties].
  GetStorageClassResultTypePropertiesUnion? get typePropertiesValue =>
      pulumi.decodeOptional(
        typeProperties,
        GetStorageClassResultTypePropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessModes': ?accessModes,
      'allowVolumeExpansion': ?allowVolumeExpansion,
      'azureApiVersion': ?azureApiVersion,
      'dataResilience': ?dataResilience,
      'failoverSpeed': ?failoverSpeed,
      'id': ?id,
      'limitations': ?limitations,
      'mountOptions': ?mountOptions,
      'name': ?name,
      'performance': ?performance,
      'priority': ?priority,
      'provisioner': ?provisioner,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'typeProperties': ?typeProperties,
      'volumeBindingMode': ?volumeBindingMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessModes: pulumi.decodeOptional(
        map['accessModes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowVolumeExpansion: pulumi.decodeOptional(
        map['allowVolumeExpansion'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      dataResilience: pulumi.decodeOptional(
        map['dataResilience'],
        pulumi.decodeString,
      ),
      failoverSpeed: pulumi.decodeOptional(
        map['failoverSpeed'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      limitations: pulumi.decodeOptional(
        map['limitations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mountOptions: pulumi.decodeOptional(
        map['mountOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      performance: pulumi.decodeOptional(
        map['performance'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeNumber),
      provisioner: pulumi.decodeOptional(
        map['provisioner'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      typeProperties: pulumi.decodeOptional(
        map['typeProperties'],
        (value) => value,
      ),
      volumeBindingMode: pulumi.decodeOptional(
        map['volumeBindingMode'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GetStorageClassResultTypePropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetStorageClassResultTypePropertiesUnion item => item,
    BlobStorageClassTypePropertiesResponse item =>
      GetStorageClassResultTypePropertiesUnionAsBlobStorageClassTypePropertiesResponse(
        item,
      ),
    NfsStorageClassTypePropertiesResponse item =>
      GetStorageClassResultTypePropertiesUnionAsNfsStorageClassTypePropertiesResponse(
        item,
      ),
    NativeStorageClassTypePropertiesResponse item =>
      GetStorageClassResultTypePropertiesUnionAsNativeStorageClassTypePropertiesResponse(
        item,
      ),
    RwxStorageClassTypePropertiesResponse item =>
      GetStorageClassResultTypePropertiesUnionAsRwxStorageClassTypePropertiesResponse(
        item,
      ),
    SmbStorageClassTypePropertiesResponse item =>
      GetStorageClassResultTypePropertiesUnionAsSmbStorageClassTypePropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetStorageClassResultTypePropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetStorageClassResultTypePropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Blob' =>
      GetStorageClassResultTypePropertiesUnionAsBlobStorageClassTypePropertiesResponse(
        BlobStorageClassTypePropertiesResponse.fromMap(map),
      ),
    'NFS' =>
      GetStorageClassResultTypePropertiesUnionAsNfsStorageClassTypePropertiesResponse(
        NfsStorageClassTypePropertiesResponse.fromMap(map),
      ),
    'Native' =>
      GetStorageClassResultTypePropertiesUnionAsNativeStorageClassTypePropertiesResponse(
        NativeStorageClassTypePropertiesResponse.fromMap(map),
      ),
    'RWX' =>
      GetStorageClassResultTypePropertiesUnionAsRwxStorageClassTypePropertiesResponse(
        RwxStorageClassTypePropertiesResponse.fromMap(map),
      ),
    'SMB' =>
      GetStorageClassResultTypePropertiesUnionAsSmbStorageClassTypePropertiesResponse(
        SmbStorageClassTypePropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetStorageClassResultTypePropertiesUnion discriminator',
    ),
  };
}

final class const GetStorageClassResultTypePropertiesUnionAsBlobStorageClassTypePropertiesResponse(
  final BlobStorageClassTypePropertiesResponse value,
) extends GetStorageClassResultTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Blob', ...value.toMap()};
}

final class const GetStorageClassResultTypePropertiesUnionAsNfsStorageClassTypePropertiesResponse(
  final NfsStorageClassTypePropertiesResponse value,
) extends GetStorageClassResultTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'NFS', ...value.toMap()};
}

final class const GetStorageClassResultTypePropertiesUnionAsNativeStorageClassTypePropertiesResponse(
  final NativeStorageClassTypePropertiesResponse value,
) extends GetStorageClassResultTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Native', ...value.toMap()};
}

final class const GetStorageClassResultTypePropertiesUnionAsRwxStorageClassTypePropertiesResponse(
  final RwxStorageClassTypePropertiesResponse value,
) extends GetStorageClassResultTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'RWX', ...value.toMap()};
}

final class const GetStorageClassResultTypePropertiesUnionAsSmbStorageClassTypePropertiesResponse(
  final SmbStorageClassTypePropertiesResponse value,
) extends GetStorageClassResultTypePropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SMB', ...value.toMap()};
}
