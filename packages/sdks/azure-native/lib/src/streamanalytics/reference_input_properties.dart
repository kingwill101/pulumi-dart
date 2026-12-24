import 'package:pulumi/pulumi.dart' as pulumi;

import 'avro_serialization.dart';
import 'azure_sql_reference_input_data_source.dart';
import 'blob_reference_input_data_source.dart';
import 'compression.dart';
import 'csv_serialization.dart';
import 'file_reference_input_data_source.dart';
import 'json_serialization.dart';
import 'parquet_serialization.dart';

/// The properties that are associated with an input containing reference data.
class const ReferenceInputProperties({
  /// Describes how input data is compressed
  final pulumi.Input<Compression?>? compression,

  /// Describes an input data source that contains reference data. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<dynamic>? datasource,

  /// partitionKey Describes a key in the input data which is used for partitioning the input data
  final pulumi.Input<String?>? partitionKey,

  /// Describes how data from an input is serialized or how data is serialized when written to an output. Required on PUT (CreateOrReplace) requests.
  final pulumi.Input<dynamic>? serialization,

  /// Indicates whether the input is a source of reference data or stream data. Required on PUT (CreateOrReplace) requests.
  /// Expected value is 'Reference'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [datasource].
  pulumi.Output<ReferenceInputPropertiesDatasourceUnion?>?
  get datasourceValue => switch (datasource) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<ReferenceInputPropertiesDatasourceUnion?>(
        input,
        (value) => value == null
            ? null
            : ReferenceInputPropertiesDatasourceUnion.fromValue(value),
      ),
  };

  /// Typed view of [serialization].
  pulumi.Output<ReferenceInputPropertiesSerializationUnion?>?
  get serializationValue => switch (serialization) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<ReferenceInputPropertiesSerializationUnion?>(
        input,
        (value) => value == null
            ? null
            : ReferenceInputPropertiesSerializationUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compression':
          ?pulumi.Input.mapOptionalInputValue<
            Compression,
            Map<String, dynamic>
          >(compression, (value) => value.toMap()),
      'datasource': ?datasource,
      'partitionKey': ?partitionKey,
      'serialization': ?serialization,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compression: pulumi.decodeOptionalObjectInput(
        map['compression'],
        Compression.fromMap,
      ),
      datasource: pulumi.decodeOptionalInput(
        map['datasource'],
        (value) => value,
      ),
      partitionKey: pulumi.decodeOptionalInput(
        map['partitionKey'],
        pulumi.decodeString,
      ),
      serialization: pulumi.decodeOptionalInput(
        map['serialization'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class ReferenceInputPropertiesDatasourceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ReferenceInputPropertiesDatasourceUnion item => item,
    FileReferenceInputDataSource item =>
      ReferenceInputPropertiesDatasourceUnionAsFileReferenceInputDataSource(
        item,
      ),
    AzureSqlReferenceInputDataSource item =>
      ReferenceInputPropertiesDatasourceUnionAsAzureSqlReferenceInputDataSource(
        item,
      ),
    BlobReferenceInputDataSource item =>
      ReferenceInputPropertiesDatasourceUnionAsBlobReferenceInputDataSource(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ReferenceInputPropertiesDatasourceUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ReferenceInputPropertiesDatasourceUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'File' =>
      ReferenceInputPropertiesDatasourceUnionAsFileReferenceInputDataSource(
        FileReferenceInputDataSource.fromMap(map),
      ),
    'Microsoft.Sql/Server/Database' =>
      ReferenceInputPropertiesDatasourceUnionAsAzureSqlReferenceInputDataSource(
        AzureSqlReferenceInputDataSource.fromMap(map),
      ),
    'Microsoft.Storage/Blob' =>
      ReferenceInputPropertiesDatasourceUnionAsBlobReferenceInputDataSource(
        BlobReferenceInputDataSource.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ReferenceInputPropertiesDatasourceUnion discriminator',
    ),
  };
}

final class const ReferenceInputPropertiesDatasourceUnionAsFileReferenceInputDataSource(
  final FileReferenceInputDataSource value,
) extends ReferenceInputPropertiesDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'File', ...value.toMap()};
}

final class const ReferenceInputPropertiesDatasourceUnionAsAzureSqlReferenceInputDataSource(
  final AzureSqlReferenceInputDataSource value,
) extends ReferenceInputPropertiesDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.Sql/Server/Database',
    ...value.toMap(),
  };
}

final class const ReferenceInputPropertiesDatasourceUnionAsBlobReferenceInputDataSource(
  final BlobReferenceInputDataSource value,
) extends ReferenceInputPropertiesDatasourceUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Microsoft.Storage/Blob',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'type' wire property.
sealed class ReferenceInputPropertiesSerializationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ReferenceInputPropertiesSerializationUnion item => item,
    AvroSerialization item =>
      ReferenceInputPropertiesSerializationUnionAsAvroSerialization(item),
    CsvSerialization item =>
      ReferenceInputPropertiesSerializationUnionAsCsvSerialization(item),
    JsonSerialization item =>
      ReferenceInputPropertiesSerializationUnionAsJsonSerialization(item),
    ParquetSerialization item =>
      ReferenceInputPropertiesSerializationUnionAsParquetSerialization(item),
    Map map => pulumi.decodeObject(
      map,
      ReferenceInputPropertiesSerializationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ReferenceInputPropertiesSerializationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Avro' => ReferenceInputPropertiesSerializationUnionAsAvroSerialization(
      AvroSerialization.fromMap(map),
    ),
    'Csv' => ReferenceInputPropertiesSerializationUnionAsCsvSerialization(
      CsvSerialization.fromMap(map),
    ),
    'Json' => ReferenceInputPropertiesSerializationUnionAsJsonSerialization(
      JsonSerialization.fromMap(map),
    ),
    'Parquet' =>
      ReferenceInputPropertiesSerializationUnionAsParquetSerialization(
        ParquetSerialization.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ReferenceInputPropertiesSerializationUnion discriminator',
    ),
  };
}

final class const ReferenceInputPropertiesSerializationUnionAsAvroSerialization(
  final AvroSerialization value,
) extends ReferenceInputPropertiesSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Avro', ...value.toMap()};
}

final class const ReferenceInputPropertiesSerializationUnionAsCsvSerialization(
  final CsvSerialization value,
) extends ReferenceInputPropertiesSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Csv', ...value.toMap()};
}

final class const ReferenceInputPropertiesSerializationUnionAsJsonSerialization(
  final JsonSerialization value,
) extends ReferenceInputPropertiesSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Json', ...value.toMap()};
}

final class const ReferenceInputPropertiesSerializationUnionAsParquetSerialization(
  final ParquetSerialization value,
) extends ReferenceInputPropertiesSerializationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Parquet', ...value.toMap()};
}
