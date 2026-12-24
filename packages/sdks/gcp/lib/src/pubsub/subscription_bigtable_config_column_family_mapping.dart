// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscription_bigtable_config_column_family_mapping_delimited_key.dart';

class const SubscriptionBigtableConfigColumnFamilyMapping({
  /// If set, the row key is constructed from the given key fields and delimiter. All key fields
  /// must be present in the message; otherwise, the message remains in the subscription backlog.
  /// Structure is documented below.
  final pulumi.Input<
    SubscriptionBigtableConfigColumnFamilyMappingDelimitedKey?
  >?
  delimitedKey,

  /// If set, the row key is constructed from the field names of the table's
  /// [structured row key](https://cloud.google.com/bigtable/docs/manage-row-key-schemas).
  /// If a field is nullable in the structured row key, it need not be present in the message;
  /// null will be used instead.
  final pulumi.Input<Map<String, dynamic>?>? rowKeySchema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delimitedKey':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriptionBigtableConfigColumnFamilyMappingDelimitedKey,
            Map<String, dynamic>
          >(delimitedKey, (value) => value.toMap()),
      'rowKeySchema': ?rowKeySchema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delimitedKey: pulumi.decodeOptionalObjectInput(
        map['delimitedKey'],
        SubscriptionBigtableConfigColumnFamilyMappingDelimitedKey.fromMap,
      ),
      rowKeySchema: pulumi.decodeOptionalInput(
        map['rowKeySchema'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
