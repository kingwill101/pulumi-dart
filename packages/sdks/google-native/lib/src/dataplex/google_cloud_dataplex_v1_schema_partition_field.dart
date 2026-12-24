// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_schema_partition_field_type.dart';

/// Represents a key field within the entity's partition structure. You could have up to 20 partition fields, but only the first 10 partitions have the filtering ability due to performance consideration. Note: Partition fields are immutable.
class const GoogleCloudDataplexV1SchemaPartitionField({
  /// Partition field name must consist of letters, numbers, and underscores only, with a maximum of length of 256 characters, and must begin with a letter or underscore..
  required final pulumi.Input<String> name,

  /// Immutable. The type of field.
  required final pulumi.Input<GoogleCloudDataplexV1SchemaPartitionFieldType>
  type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'type':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1SchemaPartitionFieldType,
            String
          >(type, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeEnumInput(
        map['type'],
        GoogleCloudDataplexV1SchemaPartitionFieldType.fromValue,
      ),
    );
  }
}
