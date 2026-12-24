// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'change_stream_config.dart';
import 'split.dart';
import 'table_granularity.dart';

/// {@template pulumi_bigtableadmin_v2_table_args_doc}
/// The set of arguments for Table.
/// {@endtemplate}
/// {@macro pulumi_bigtableadmin_v2_table_args_doc}
class const TableArgs({
  /// If specified, enable the change stream on this table. Otherwise, the change stream is disabled and the change stream is not retained.
  final pulumi.Input<ChangeStreamConfig?>? changeStreamConfig,

  /// The column families configured for this table, mapped by column family ID. Views: `SCHEMA_VIEW`, `STATS_VIEW`, `FULL`
  final pulumi.Input<Map<String, String>?>? columnFamilies,

  /// Set to true to make the table protected against data loss. i.e. deleting the following resources through Admin APIs are prohibited: * The table. * The column families in the table. * The instance containing the table. Note one can still delete the data stored in the table through Data APIs.
  final pulumi.Input<bool?>? deletionProtection,

  /// Immutable. The granularity (i.e. `MILLIS`) at which timestamps are stored in this table. Timestamps not matching the granularity will be rejected. If unspecified at creation time, the value will be set to `MILLIS`. Views: `SCHEMA_VIEW`, `FULL`.
  final pulumi.Input<TableGranularity?>? granularity,

  /// The optional list of row keys that will be used to initially split the table into several tablets (tablets are similar to HBase regions). Given two split keys, `s1` and `s2`, three tablets will be created, spanning the key ranges: `[, s1), [s1, s2), [s2, )`. Example: * Row keys := `["a", "apple", "custom", "customer_1", "customer_2",` `"other", "zz"]` * initial_split_keys := `["apple", "customer_1", "customer_2", "other"]` * Key assignment: - Tablet 1 `[, apple) =&gt; {"a"}.` - Tablet 2 `[apple, customer_1) =&gt; {"apple", "custom"}.` - Tablet 3 `[customer_1, customer_2) =&gt; {"customer_1"}.` - Tablet 4 `[customer_2, other) =&gt; {"customer_2"}.` - Tablet 5 `[other, ) =&gt; {"other", "zz"}.`
  final pulumi.Input<List<Split>?>? initialSplits,
  required final pulumi.Input<String> instanceId,

  /// The unique name of the table. Values are of the form `projects/{project}/instances/{instance}/tables/_a-zA-Z0-9*`. Views: `NAME_ONLY`, `SCHEMA_VIEW`, `REPLICATION_VIEW`, `STATS_VIEW`, `FULL`
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// The name by which the new table should be referred to within the parent instance, e.g., `foobar` rather than `{parent}/tables/foobar`. Maximum 50 characters.
  required final pulumi.Input<String> tableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'changeStreamConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ChangeStreamConfig,
            Map<String, dynamic>
          >(changeStreamConfig, (value) => value.toMap()),
      'columnFamilies': ?columnFamilies,
      'deletionProtection': ?deletionProtection,
      'granularity':
          ?pulumi.Input.mapOptionalInputValue<TableGranularity, String>(
            granularity,
            (value) => value.wireValue,
          ),
      'initialSplits':
          ?pulumi.Input.mapOptionalInputValue<
            List<Split>,
            List<Map<String, dynamic>>
          >(
            initialSplits,
            (value) => pulumi.Input.encodeList<Split, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'instanceId': instanceId,
      'name': ?name,
      'project': ?project,
      'tableId': tableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      changeStreamConfig: pulumi.decodeOptionalObjectInput(
        map['changeStreamConfig'],
        ChangeStreamConfig.fromMap,
      ),
      columnFamilies: pulumi.decodeOptionalInput(
        map['columnFamilies'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      deletionProtection: pulumi.decodeOptionalInput(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      granularity: pulumi.decodeEnumOptionalInput(
        map['granularity'],
        TableGranularity.fromValue,
      ),
      initialSplits: pulumi.decodeOptionalInput(
        map['initialSplits'],
        (value) => pulumi.decodeObjectList(value, Split.fromMap),
      ),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      tableId: pulumi.decodeInput(map['tableId'], pulumi.decodeString),
    );
  }
}
