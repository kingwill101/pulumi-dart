// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_get_table_entities_get_table_entities_args_doc}
/// Arguments for getTableEntities.
/// {@endtemplate}
/// {@macro pulumi_storage_get_table_entities_get_table_entities_args_doc}
class const GetTableEntitiesArgs({
  /// The filter used to retrieve the entities.
  required final pulumi.Input<String> filter,

  /// A list of properties to select from the returned Storage Table Entities.
  final pulumi.Input<List<String>?>? selects,

  /// The Storage Table ID where the entities exist.
  required final pulumi.Input<String> storageTableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': filter,
      'selects': ?selects,
      'storageTableId': storageTableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeInput(map['filter'], pulumi.decodeString),
      selects: pulumi.decodeOptionalInput(
        map['selects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      storageTableId: pulumi.decodeInput(
        map['storageTableId'],
        pulumi.decodeString,
      ),
    );
  }
}
