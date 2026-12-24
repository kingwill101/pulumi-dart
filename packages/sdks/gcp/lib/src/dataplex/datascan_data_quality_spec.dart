// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'datascan_data_quality_spec_post_scan_actions.dart';
import 'datascan_data_quality_spec_rule.dart';

class const DatascanDataQualitySpec({
  /// If set, the latest DataScan job result will be published to Dataplex Catalog.
  final pulumi.Input<bool?>? catalogPublishingEnabled,

  /// If set to true, the scan will retrieve rules defined in Data Catalog for the resource.
  final pulumi.Input<bool?>? enableCatalogBasedRules,

  /// A filter to selectively run a subset of rules.
  final pulumi.Input<String?>? filter,

  /// Actions to take upon job completion.
  /// Structure is documented below.
  final pulumi.Input<DatascanDataQualitySpecPostScanActions?>? postScanActions,

  /// A filter applied to all rows in a single DataScan job. The filter needs to be a valid SQL expression for a WHERE clause in BigQuery standard SQL syntax. Example: col1 &gt;= 0 AND col2 &lt; 10
  final pulumi.Input<String?>? rowFilter,

  /// The list of rules to evaluate against a data source. At least one rule is required.
  /// Structure is documented below.
  final pulumi.Input<List<DatascanDataQualitySpecRule>?>? rules,

  /// The percentage of the records to be selected from the dataset for DataScan.
  /// Value can range between 0.0 and 100.0 with up to 3 significant decimal digits.
  /// Sampling is not applied if `samplingPercent` is not specified, 0 or 100.
  final pulumi.Input<double?>? samplingPercent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogPublishingEnabled': ?catalogPublishingEnabled,
      'enableCatalogBasedRules': ?enableCatalogBasedRules,
      'filter': ?filter,
      'postScanActions':
          ?pulumi.Input.mapOptionalInputValue<
            DatascanDataQualitySpecPostScanActions,
            Map<String, dynamic>
          >(postScanActions, (value) => value.toMap()),
      'rowFilter': ?rowFilter,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatascanDataQualitySpecRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  DatascanDataQualitySpecRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'samplingPercent': ?samplingPercent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogPublishingEnabled: pulumi.decodeOptionalInput(
        map['catalogPublishingEnabled'],
        pulumi.decodeBool,
      ),
      enableCatalogBasedRules: pulumi.decodeOptionalInput(
        map['enableCatalogBasedRules'],
        pulumi.decodeBool,
      ),
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      postScanActions: pulumi.decodeOptionalObjectInput(
        map['postScanActions'],
        DatascanDataQualitySpecPostScanActions.fromMap,
      ),
      rowFilter: pulumi.decodeOptionalInput(
        map['rowFilter'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, DatascanDataQualitySpecRule.fromMap),
      ),
      samplingPercent: pulumi.decodeOptionalInput(
        map['samplingPercent'],
        pulumi.decodeNumber,
      ),
    );
  }
}
