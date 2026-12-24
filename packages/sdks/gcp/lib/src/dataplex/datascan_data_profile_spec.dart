// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'datascan_data_profile_spec_exclude_fields.dart';
import 'datascan_data_profile_spec_include_fields.dart';
import 'datascan_data_profile_spec_post_scan_actions.dart';

class const DatascanDataProfileSpec({
  /// If set, the latest DataScan job result will be published to Dataplex Catalog.
  final pulumi.Input<bool?>? catalogPublishingEnabled,

  /// The fields to exclude from data profile.
  /// If specified, the fields will be excluded from data profile, regardless of `includeFields` value.
  /// Structure is documented below.
  final pulumi.Input<DatascanDataProfileSpecExcludeFields?>? excludeFields,

  /// The fields to include in data profile.
  /// If not specified, all fields at the time of profile scan job execution are included, except for ones listed in `excludeFields`.
  /// Structure is documented below.
  final pulumi.Input<DatascanDataProfileSpecIncludeFields?>? includeFields,

  /// The execution mode for the profile scan.
  /// Possible values are: `STANDARD`, `LIGHTWEIGHT`.
  final pulumi.Input<String?>? mode,

  /// Actions to take upon job completion.
  /// Structure is documented below.
  final pulumi.Input<DatascanDataProfileSpecPostScanActions?>? postScanActions,

  /// A filter applied to all rows in a single DataScan job. The filter needs to be a valid SQL expression for a WHERE clause in BigQuery standard SQL syntax. Example: col1 &gt;= 0 AND col2 &lt; 10
  final pulumi.Input<String?>? rowFilter,

  /// The percentage of the records to be selected from the dataset for DataScan.
  /// Value can range between 0.0 and 100.0 with up to 3 significant decimal digits.
  /// Sampling is not applied if `samplingPercent` is not specified, 0 or 100.
  final pulumi.Input<double?>? samplingPercent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogPublishingEnabled': ?catalogPublishingEnabled,
      'excludeFields':
          ?pulumi.Input.mapOptionalInputValue<
            DatascanDataProfileSpecExcludeFields,
            Map<String, dynamic>
          >(excludeFields, (value) => value.toMap()),
      'includeFields':
          ?pulumi.Input.mapOptionalInputValue<
            DatascanDataProfileSpecIncludeFields,
            Map<String, dynamic>
          >(includeFields, (value) => value.toMap()),
      'mode': ?mode,
      'postScanActions':
          ?pulumi.Input.mapOptionalInputValue<
            DatascanDataProfileSpecPostScanActions,
            Map<String, dynamic>
          >(postScanActions, (value) => value.toMap()),
      'rowFilter': ?rowFilter,
      'samplingPercent': ?samplingPercent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogPublishingEnabled: pulumi.decodeOptionalInput(
        map['catalogPublishingEnabled'],
        pulumi.decodeBool,
      ),
      excludeFields: pulumi.decodeOptionalObjectInput(
        map['excludeFields'],
        DatascanDataProfileSpecExcludeFields.fromMap,
      ),
      includeFields: pulumi.decodeOptionalObjectInput(
        map['includeFields'],
        DatascanDataProfileSpecIncludeFields.fromMap,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      postScanActions: pulumi.decodeOptionalObjectInput(
        map['postScanActions'],
        DatascanDataProfileSpecPostScanActions.fromMap,
      ),
      rowFilter: pulumi.decodeOptionalInput(
        map['rowFilter'],
        pulumi.decodeString,
      ),
      samplingPercent: pulumi.decodeOptionalInput(
        map['samplingPercent'],
        pulumi.decodeNumber,
      ),
    );
  }
}
