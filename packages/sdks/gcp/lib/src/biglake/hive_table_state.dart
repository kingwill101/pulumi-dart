// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hive_table_partition_key.dart';
import 'hive_table_storage_descriptor.dart';

/// Input properties used for looking up and filtering HiveTable resources.
class const HiveTableState({
  /// The Hive catalog where the table is located.
  final pulumi.Input<String?>? catalog,

  /// Output only. The creation time of the table.
  final pulumi.Input<String?>? createTime,

  /// The Hive database where the table is located.
  final pulumi.Input<String?>? database,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Description of the table.
  final pulumi.Input<String?>? description,

  /// Output only. Last access time of the table.
  final pulumi.Input<String?>? lastAccessTime,

  /// The name of the table.
  final pulumi.Input<String?>? name,

  /// Additional parameters associated with the table.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Partition keys of the table.
  /// Structure is documented below.
  final pulumi.Input<List<HiveTablePartitionKey>?>? partitionKeys,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Storage descriptor of the table.
  /// Structure is documented below.
  final pulumi.Input<HiveTableStorageDescriptor?>? storageDescriptor,

  /// Output only. The type of the table.
  final pulumi.Input<String?>? tableType,

  /// Output only. The update time of the table
  final pulumi.Input<String?>? updateTime,

  /// Expanded view text for Hive views. Empty for non-view.
  final pulumi.Input<String?>? viewExpandedText,

  /// Original view text for Hive views. Empty for non-view.
  final pulumi.Input<String?>? viewOriginalText,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalog': ?catalog,
      'createTime': ?createTime,
      'database': ?database,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'lastAccessTime': ?lastAccessTime,
      'name': ?name,
      'parameters': ?parameters,
      'partitionKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<HiveTablePartitionKey>,
            List<Map<String, dynamic>>
          >(
            partitionKeys,
            (value) =>
                pulumi.Input.encodeList<
                  HiveTablePartitionKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
      'storageDescriptor':
          ?pulumi.Input.mapOptionalInputValue<
            HiveTableStorageDescriptor,
            Map<String, dynamic>
          >(storageDescriptor, (value) => value.toMap()),
      'tableType': ?tableType,
      'updateTime': ?updateTime,
      'viewExpandedText': ?viewExpandedText,
      'viewOriginalText': ?viewOriginalText,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalog: pulumi.decodeOptionalInput(map['catalog'], pulumi.decodeString),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      database: pulumi.decodeOptionalInput(
        map['database'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      lastAccessTime: pulumi.decodeOptionalInput(
        map['lastAccessTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      partitionKeys: pulumi.decodeOptionalInput(
        map['partitionKeys'],
        (value) =>
            pulumi.decodeObjectList(value, HiveTablePartitionKey.fromMap),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      storageDescriptor: pulumi.decodeOptionalObjectInput(
        map['storageDescriptor'],
        HiveTableStorageDescriptor.fromMap,
      ),
      tableType: pulumi.decodeOptionalInput(
        map['tableType'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      viewExpandedText: pulumi.decodeOptionalInput(
        map['viewExpandedText'],
        pulumi.decodeString,
      ),
      viewOriginalText: pulumi.decodeOptionalInput(
        map['viewOriginalText'],
        pulumi.decodeString,
      ),
    );
  }
}
