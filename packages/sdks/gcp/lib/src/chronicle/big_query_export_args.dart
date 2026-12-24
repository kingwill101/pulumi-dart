// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'big_query_export_entity_graph_settings.dart';
import 'big_query_export_ioc_matches_settings.dart';
import 'big_query_export_rule_detections_settings.dart';
import 'big_query_export_udm_events_aggregates_settings.dart';
import 'big_query_export_udm_events_settings.dart';

/// {@template pulumi_chronicle_big_query_export_big_query_export_args_doc}
/// The set of arguments for BigQueryExport.
/// {@endtemplate}
/// {@macro pulumi_chronicle_big_query_export_big_query_export_args_doc}
class const BigQueryExportArgs({
  /// The BigQueryExportPackage entitled for the Chronicle instance.
  /// Possible values are: `BIG_QUERY_EXPORT_PACKAGE_BYOBQ`, `BIG_QUERY_EXPORT_PACKAGE_ADVANCED`.
  final pulumi.Input<String?>? bigQueryExportPackage,

  /// The export settings for a data source.
  /// Structure is documented below.
  final pulumi.Input<BigQueryExportEntityGraphSettings?>? entityGraphSettings,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> instance,

  /// The export settings for a data source.
  /// Structure is documented below.
  final pulumi.Input<BigQueryExportIocMatchesSettings?>? iocMatchesSettings,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The export settings for a data source.
  /// Structure is documented below.
  final pulumi.Input<BigQueryExportRuleDetectionsSettings?>?
  ruleDetectionsSettings,

  /// The export settings for a data source.
  /// Structure is documented below.
  final pulumi.Input<BigQueryExportUdmEventsAggregatesSettings?>?
  udmEventsAggregatesSettings,

  /// The export settings for a data source.
  /// Structure is documented below.
  final pulumi.Input<BigQueryExportUdmEventsSettings?>? udmEventsSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigQueryExportPackage': ?bigQueryExportPackage,
      'entityGraphSettings':
          ?pulumi.Input.mapOptionalInputValue<
            BigQueryExportEntityGraphSettings,
            Map<String, dynamic>
          >(entityGraphSettings, (value) => value.toMap()),
      'instance': instance,
      'iocMatchesSettings':
          ?pulumi.Input.mapOptionalInputValue<
            BigQueryExportIocMatchesSettings,
            Map<String, dynamic>
          >(iocMatchesSettings, (value) => value.toMap()),
      'location': location,
      'project': ?project,
      'ruleDetectionsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            BigQueryExportRuleDetectionsSettings,
            Map<String, dynamic>
          >(ruleDetectionsSettings, (value) => value.toMap()),
      'udmEventsAggregatesSettings':
          ?pulumi.Input.mapOptionalInputValue<
            BigQueryExportUdmEventsAggregatesSettings,
            Map<String, dynamic>
          >(udmEventsAggregatesSettings, (value) => value.toMap()),
      'udmEventsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            BigQueryExportUdmEventsSettings,
            Map<String, dynamic>
          >(udmEventsSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigQueryExportPackage: pulumi.decodeOptionalInput(
        map['bigQueryExportPackage'],
        pulumi.decodeString,
      ),
      entityGraphSettings: pulumi.decodeOptionalObjectInput(
        map['entityGraphSettings'],
        BigQueryExportEntityGraphSettings.fromMap,
      ),
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      iocMatchesSettings: pulumi.decodeOptionalObjectInput(
        map['iocMatchesSettings'],
        BigQueryExportIocMatchesSettings.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      ruleDetectionsSettings: pulumi.decodeOptionalObjectInput(
        map['ruleDetectionsSettings'],
        BigQueryExportRuleDetectionsSettings.fromMap,
      ),
      udmEventsAggregatesSettings: pulumi.decodeOptionalObjectInput(
        map['udmEventsAggregatesSettings'],
        BigQueryExportUdmEventsAggregatesSettings.fromMap,
      ),
      udmEventsSettings: pulumi.decodeOptionalObjectInput(
        map['udmEventsSettings'],
        BigQueryExportUdmEventsSettings.fromMap,
      ),
    );
  }
}
