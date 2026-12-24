// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'big_query_export_entity_graph_settings.dart';
import 'big_query_export_ioc_matches_settings.dart';
import 'big_query_export_rule_detections_settings.dart';
import 'big_query_export_udm_events_aggregates_settings.dart';
import 'big_query_export_udm_events_settings.dart';

/// Input properties used for looking up and filtering BigQueryExport resources.
class const BigQueryExportState({
  /// The BigQueryExportPackage entitled for the Chronicle instance.
  /// Possible values are: `BIG_QUERY_EXPORT_PACKAGE_BYOBQ`, `BIG_QUERY_EXPORT_PACKAGE_ADVANCED`.
  final pulumi.Input<String?>? bigQueryExportPackage,

  /// The export settings for a data source.
  /// Structure is documented below.
  final pulumi.Input<BigQueryExportEntityGraphSettings?>? entityGraphSettings,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? instance,

  /// The export settings for a data source.
  /// Structure is documented below.
  final pulumi.Input<BigQueryExportIocMatchesSettings?>? iocMatchesSettings,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? location,

  /// Identifier. The resource name of the BigQueryExport.
  /// Format:
  /// projects/{project}/locations/{location}/instances/{instance}/bigQueryExport
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Whether the BigQueryExport has been provisioned for the Chronicle instance.
  final pulumi.Input<bool?>? provisioned,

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
      'instance': ?instance,
      'iocMatchesSettings':
          ?pulumi.Input.mapOptionalInputValue<
            BigQueryExportIocMatchesSettings,
            Map<String, dynamic>
          >(iocMatchesSettings, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'provisioned': ?provisioned,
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
      instance: pulumi.decodeOptionalInput(
        map['instance'],
        pulumi.decodeString,
      ),
      iocMatchesSettings: pulumi.decodeOptionalObjectInput(
        map['iocMatchesSettings'],
        BigQueryExportIocMatchesSettings.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      provisioned: pulumi.decodeOptionalInput(
        map['provisioned'],
        pulumi.decodeBool,
      ),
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
