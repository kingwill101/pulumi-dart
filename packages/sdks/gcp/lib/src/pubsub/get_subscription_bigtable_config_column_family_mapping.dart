// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_subscription_bigtable_config_column_family_mapping_delimited_key.dart';

class const GetSubscriptionBigtableConfigColumnFamilyMapping({
  /// If set, the row key is constructed from the given key fields and delimiter. All key fields
  /// must be present in the message; otherwise, the message remains in the subscription backlog.
  required final pulumi.Input<
    List<GetSubscriptionBigtableConfigColumnFamilyMappingDelimitedKey>
  >
  delimitedKeys,

  /// If set, the row key is constructed from the field names of the table's
  /// [structured row key](https://cloud.google.com/bigtable/docs/manage-row-key-schemas).
  /// If a field is nullable in the structured row key, it need not be present in the message;
  /// null will be used instead.
  required final pulumi.Input<List<Map<String, dynamic>>> rowKeySchemas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delimitedKeys':
          pulumi.Input.mapInputValue<
            List<GetSubscriptionBigtableConfigColumnFamilyMappingDelimitedKey>,
            List<Map<String, dynamic>>
          >(
            delimitedKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetSubscriptionBigtableConfigColumnFamilyMappingDelimitedKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rowKeySchemas': rowKeySchemas,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delimitedKeys: pulumi.decodeInput(
        map['delimitedKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSubscriptionBigtableConfigColumnFamilyMappingDelimitedKey.fromMap,
        ),
      ),
      rowKeySchemas: pulumi.decodeInput(
        map['rowKeySchemas'],
        (value) => pulumi.decodeList(
          value,
          (value) => (value as Map).cast<String, dynamic>(),
        ),
      ),
    );
  }
}
