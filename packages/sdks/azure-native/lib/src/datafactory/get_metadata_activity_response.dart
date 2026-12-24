import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency_response.dart';
import 'activity_policy_response.dart';
import 'amazon_s3_compatible_read_settings_response.dart';
import 'amazon_s3_read_settings_response.dart';
import 'azure_blob_fsread_settings_response.dart';
import 'azure_blob_storage_read_settings_response.dart';
import 'azure_data_lake_store_read_settings_response.dart';
import 'azure_file_storage_read_settings_response.dart';
import 'binary_read_settings_response.dart';
import 'dataset_reference_response.dart';
import 'delimited_text_read_settings_response.dart';
import 'file_server_read_settings_response.dart';
import 'ftp_read_settings_response.dart';
import 'google_cloud_storage_read_settings_response.dart';
import 'hdfs_read_settings_response.dart';
import 'http_read_settings_response.dart';
import 'json_read_settings_response.dart';
import 'lake_house_read_settings_response.dart';
import 'linked_service_reference_response.dart';
import 'oracle_cloud_storage_read_settings_response.dart';
import 'parquet_read_settings_response.dart';
import 'sftp_read_settings_response.dart';
import 'user_property_response.dart';
import 'xml_read_settings_response.dart';

/// Activity to get metadata of dataset
class const GetMetadataActivityResponse({
  /// GetMetadata activity dataset reference.
  required final pulumi.Input<DatasetReferenceResponse> dataset,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependencyResponse>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// Fields of metadata to get from dataset.
  final pulumi.Input<List<dynamic>?>? fieldList,

  /// GetMetadata activity format settings.
  final pulumi.Input<dynamic>? formatSettings,

  /// Linked service reference.
  final pulumi.Input<LinkedServiceReferenceResponse?>? linkedServiceName,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<String?>? onInactiveMarkAs,

  /// Activity policy.
  final pulumi.Input<ActivityPolicyResponse?>? policy,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<String?>? state,

  /// GetMetadata activity store settings.
  final pulumi.Input<dynamic>? storeSettings,

  /// Type of activity.
  /// Expected value is 'GetMetadata'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserPropertyResponse>?>? userProperties,
}) {
  /// Typed view of [formatSettings].
  pulumi.Output<GetMetadataActivityResponseFormatSettingsUnion?>?
  get formatSettingsValue => switch (formatSettings) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<GetMetadataActivityResponseFormatSettingsUnion?>(
        input,
        (value) => value == null
            ? null
            : GetMetadataActivityResponseFormatSettingsUnion.fromValue(value),
      ),
  };

  /// Typed view of [storeSettings].
  pulumi.Output<GetMetadataActivityResponseStoreSettingsUnion?>?
  get storeSettingsValue => switch (storeSettings) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<GetMetadataActivityResponseStoreSettingsUnion?>(
        input,
        (value) => value == null
            ? null
            : GetMetadataActivityResponseStoreSettingsUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataset':
          pulumi.Input.mapInputValue<
            DatasetReferenceResponse,
            Map<String, dynamic>
          >(dataset, (value) => value.toMap()),
      'dependsOn':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActivityDependencyResponse>,
            List<Map<String, dynamic>>
          >(
            dependsOn,
            (value) =>
                pulumi.Input.encodeList<
                  ActivityDependencyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'fieldList': ?fieldList,
      'formatSettings': ?formatSettings,
      'linkedServiceName':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReferenceResponse,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'name': name,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            ActivityPolicyResponse,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'state': ?state,
      'storeSettings': ?storeSettings,
      'type': type,
      'userProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserPropertyResponse>,
            List<Map<String, dynamic>>
          >(
            userProperties,
            (value) =>
                pulumi.Input.encodeList<
                  UserPropertyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeObjectInput(
        map['dataset'],
        DatasetReferenceResponse.fromMap,
      ),
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) =>
            pulumi.decodeObjectList(value, ActivityDependencyResponse.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      fieldList: pulumi.decodeOptionalInput(
        map['fieldList'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      formatSettings: pulumi.decodeOptionalInput(
        map['formatSettings'],
        (value) => value,
      ),
      linkedServiceName: pulumi.decodeOptionalObjectInput(
        map['linkedServiceName'],
        LinkedServiceReferenceResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        ActivityPolicyResponse.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      storeSettings: pulumi.decodeOptionalInput(
        map['storeSettings'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userProperties: pulumi.decodeOptionalInput(
        map['userProperties'],
        (value) => pulumi.decodeObjectList(value, UserPropertyResponse.fromMap),
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GetMetadataActivityResponseFormatSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetMetadataActivityResponseFormatSettingsUnion item => item,
    BinaryReadSettingsResponse item =>
      GetMetadataActivityResponseFormatSettingsUnionAsBinaryReadSettingsResponse(
        item,
      ),
    DelimitedTextReadSettingsResponse item =>
      GetMetadataActivityResponseFormatSettingsUnionAsDelimitedTextReadSettingsResponse(
        item,
      ),
    JsonReadSettingsResponse item =>
      GetMetadataActivityResponseFormatSettingsUnionAsJsonReadSettingsResponse(
        item,
      ),
    ParquetReadSettingsResponse item =>
      GetMetadataActivityResponseFormatSettingsUnionAsParquetReadSettingsResponse(
        item,
      ),
    XmlReadSettingsResponse item =>
      GetMetadataActivityResponseFormatSettingsUnionAsXmlReadSettingsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetMetadataActivityResponseFormatSettingsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetMetadataActivityResponseFormatSettingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'BinaryReadSettings' =>
      GetMetadataActivityResponseFormatSettingsUnionAsBinaryReadSettingsResponse(
        BinaryReadSettingsResponse.fromMap(map),
      ),
    'DelimitedTextReadSettings' =>
      GetMetadataActivityResponseFormatSettingsUnionAsDelimitedTextReadSettingsResponse(
        DelimitedTextReadSettingsResponse.fromMap(map),
      ),
    'JsonReadSettings' =>
      GetMetadataActivityResponseFormatSettingsUnionAsJsonReadSettingsResponse(
        JsonReadSettingsResponse.fromMap(map),
      ),
    'ParquetReadSettings' =>
      GetMetadataActivityResponseFormatSettingsUnionAsParquetReadSettingsResponse(
        ParquetReadSettingsResponse.fromMap(map),
      ),
    'XmlReadSettings' =>
      GetMetadataActivityResponseFormatSettingsUnionAsXmlReadSettingsResponse(
        XmlReadSettingsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetMetadataActivityResponseFormatSettingsUnion discriminator',
    ),
  };
}

final class const GetMetadataActivityResponseFormatSettingsUnionAsBinaryReadSettingsResponse(
  final BinaryReadSettingsResponse value,
) extends GetMetadataActivityResponseFormatSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'BinaryReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityResponseFormatSettingsUnionAsDelimitedTextReadSettingsResponse(
  final DelimitedTextReadSettingsResponse value,
) extends GetMetadataActivityResponseFormatSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DelimitedTextReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityResponseFormatSettingsUnionAsJsonReadSettingsResponse(
  final JsonReadSettingsResponse value,
) extends GetMetadataActivityResponseFormatSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'JsonReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityResponseFormatSettingsUnionAsParquetReadSettingsResponse(
  final ParquetReadSettingsResponse value,
) extends GetMetadataActivityResponseFormatSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ParquetReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityResponseFormatSettingsUnionAsXmlReadSettingsResponse(
  final XmlReadSettingsResponse value,
) extends GetMetadataActivityResponseFormatSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'XmlReadSettings', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class GetMetadataActivityResponseStoreSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetMetadataActivityResponseStoreSettingsUnion item => item,
    AmazonS3CompatibleReadSettingsResponse item =>
      GetMetadataActivityResponseStoreSettingsUnionAsAmazonS3CompatibleReadSettingsResponse(
        item,
      ),
    AmazonS3ReadSettingsResponse item =>
      GetMetadataActivityResponseStoreSettingsUnionAsAmazonS3ReadSettingsResponse(
        item,
      ),
    AzureBlobFSReadSettingsResponse item =>
      GetMetadataActivityResponseStoreSettingsUnionAsAzureBlobFSReadSettingsResponse(
        item,
      ),
    AzureBlobStorageReadSettingsResponse item =>
      GetMetadataActivityResponseStoreSettingsUnionAsAzureBlobStorageReadSettingsResponse(
        item,
      ),
    AzureDataLakeStoreReadSettingsResponse item =>
      GetMetadataActivityResponseStoreSettingsUnionAsAzureDataLakeStoreReadSettingsResponse(
        item,
      ),
    AzureFileStorageReadSettingsResponse item =>
      GetMetadataActivityResponseStoreSettingsUnionAsAzureFileStorageReadSettingsResponse(
        item,
      ),
    FileServerReadSettingsResponse item =>
      GetMetadataActivityResponseStoreSettingsUnionAsFileServerReadSettingsResponse(
        item,
      ),
    FtpReadSettingsResponse item =>
      GetMetadataActivityResponseStoreSettingsUnionAsFtpReadSettingsResponse(
        item,
      ),
    GoogleCloudStorageReadSettingsResponse item =>
      GetMetadataActivityResponseStoreSettingsUnionAsGoogleCloudStorageReadSettingsResponse(
        item,
      ),
    HdfsReadSettingsResponse item =>
      GetMetadataActivityResponseStoreSettingsUnionAsHdfsReadSettingsResponse(
        item,
      ),
    HttpReadSettingsResponse item =>
      GetMetadataActivityResponseStoreSettingsUnionAsHttpReadSettingsResponse(
        item,
      ),
    LakeHouseReadSettingsResponse item =>
      GetMetadataActivityResponseStoreSettingsUnionAsLakeHouseReadSettingsResponse(
        item,
      ),
    OracleCloudStorageReadSettingsResponse item =>
      GetMetadataActivityResponseStoreSettingsUnionAsOracleCloudStorageReadSettingsResponse(
        item,
      ),
    SftpReadSettingsResponse item =>
      GetMetadataActivityResponseStoreSettingsUnionAsSftpReadSettingsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetMetadataActivityResponseStoreSettingsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetMetadataActivityResponseStoreSettingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonS3CompatibleReadSettings' =>
      GetMetadataActivityResponseStoreSettingsUnionAsAmazonS3CompatibleReadSettingsResponse(
        AmazonS3CompatibleReadSettingsResponse.fromMap(map),
      ),
    'AmazonS3ReadSettings' =>
      GetMetadataActivityResponseStoreSettingsUnionAsAmazonS3ReadSettingsResponse(
        AmazonS3ReadSettingsResponse.fromMap(map),
      ),
    'AzureBlobFSReadSettings' =>
      GetMetadataActivityResponseStoreSettingsUnionAsAzureBlobFSReadSettingsResponse(
        AzureBlobFSReadSettingsResponse.fromMap(map),
      ),
    'AzureBlobStorageReadSettings' =>
      GetMetadataActivityResponseStoreSettingsUnionAsAzureBlobStorageReadSettingsResponse(
        AzureBlobStorageReadSettingsResponse.fromMap(map),
      ),
    'AzureDataLakeStoreReadSettings' =>
      GetMetadataActivityResponseStoreSettingsUnionAsAzureDataLakeStoreReadSettingsResponse(
        AzureDataLakeStoreReadSettingsResponse.fromMap(map),
      ),
    'AzureFileStorageReadSettings' =>
      GetMetadataActivityResponseStoreSettingsUnionAsAzureFileStorageReadSettingsResponse(
        AzureFileStorageReadSettingsResponse.fromMap(map),
      ),
    'FileServerReadSettings' =>
      GetMetadataActivityResponseStoreSettingsUnionAsFileServerReadSettingsResponse(
        FileServerReadSettingsResponse.fromMap(map),
      ),
    'FtpReadSettings' =>
      GetMetadataActivityResponseStoreSettingsUnionAsFtpReadSettingsResponse(
        FtpReadSettingsResponse.fromMap(map),
      ),
    'GoogleCloudStorageReadSettings' =>
      GetMetadataActivityResponseStoreSettingsUnionAsGoogleCloudStorageReadSettingsResponse(
        GoogleCloudStorageReadSettingsResponse.fromMap(map),
      ),
    'HdfsReadSettings' =>
      GetMetadataActivityResponseStoreSettingsUnionAsHdfsReadSettingsResponse(
        HdfsReadSettingsResponse.fromMap(map),
      ),
    'HttpReadSettings' =>
      GetMetadataActivityResponseStoreSettingsUnionAsHttpReadSettingsResponse(
        HttpReadSettingsResponse.fromMap(map),
      ),
    'LakeHouseReadSettings' =>
      GetMetadataActivityResponseStoreSettingsUnionAsLakeHouseReadSettingsResponse(
        LakeHouseReadSettingsResponse.fromMap(map),
      ),
    'OracleCloudStorageReadSettings' =>
      GetMetadataActivityResponseStoreSettingsUnionAsOracleCloudStorageReadSettingsResponse(
        OracleCloudStorageReadSettingsResponse.fromMap(map),
      ),
    'SftpReadSettings' =>
      GetMetadataActivityResponseStoreSettingsUnionAsSftpReadSettingsResponse(
        SftpReadSettingsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetMetadataActivityResponseStoreSettingsUnion discriminator',
    ),
  };
}

final class const GetMetadataActivityResponseStoreSettingsUnionAsAmazonS3CompatibleReadSettingsResponse(
  final AmazonS3CompatibleReadSettingsResponse value,
) extends GetMetadataActivityResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3CompatibleReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityResponseStoreSettingsUnionAsAmazonS3ReadSettingsResponse(
  final AmazonS3ReadSettingsResponse value,
) extends GetMetadataActivityResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3ReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityResponseStoreSettingsUnionAsAzureBlobFSReadSettingsResponse(
  final AzureBlobFSReadSettingsResponse value,
) extends GetMetadataActivityResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityResponseStoreSettingsUnionAsAzureBlobStorageReadSettingsResponse(
  final AzureBlobStorageReadSettingsResponse value,
) extends GetMetadataActivityResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityResponseStoreSettingsUnionAsAzureDataLakeStoreReadSettingsResponse(
  final AzureDataLakeStoreReadSettingsResponse value,
) extends GetMetadataActivityResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityResponseStoreSettingsUnionAsAzureFileStorageReadSettingsResponse(
  final AzureFileStorageReadSettingsResponse value,
) extends GetMetadataActivityResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityResponseStoreSettingsUnionAsFileServerReadSettingsResponse(
  final FileServerReadSettingsResponse value,
) extends GetMetadataActivityResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityResponseStoreSettingsUnionAsFtpReadSettingsResponse(
  final FtpReadSettingsResponse value,
) extends GetMetadataActivityResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FtpReadSettings', ...value.toMap()};
}

final class const GetMetadataActivityResponseStoreSettingsUnionAsGoogleCloudStorageReadSettingsResponse(
  final GoogleCloudStorageReadSettingsResponse value,
) extends GetMetadataActivityResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleCloudStorageReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityResponseStoreSettingsUnionAsHdfsReadSettingsResponse(
  final HdfsReadSettingsResponse value,
) extends GetMetadataActivityResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HdfsReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityResponseStoreSettingsUnionAsHttpReadSettingsResponse(
  final HttpReadSettingsResponse value,
) extends GetMetadataActivityResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HttpReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityResponseStoreSettingsUnionAsLakeHouseReadSettingsResponse(
  final LakeHouseReadSettingsResponse value,
) extends GetMetadataActivityResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityResponseStoreSettingsUnionAsOracleCloudStorageReadSettingsResponse(
  final OracleCloudStorageReadSettingsResponse value,
) extends GetMetadataActivityResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleCloudStorageReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityResponseStoreSettingsUnionAsSftpReadSettingsResponse(
  final SftpReadSettingsResponse value,
) extends GetMetadataActivityResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SftpReadSettings',
    ...value.toMap(),
  };
}
