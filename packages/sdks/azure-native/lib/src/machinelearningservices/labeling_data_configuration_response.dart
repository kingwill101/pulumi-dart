// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Labeling data configuration definition
class LabelingDataConfigurationResponse {
  /// Resource Id of the data asset to perform labeling.
  final pulumi.Input<String?>? dataId;

  /// Indicates whether to enable incremental data refresh.
  final pulumi.Input<String?>? incrementalDataRefresh;

  /// Creates a new [LabelingDataConfigurationResponse].
  /// [dataId] Resource Id of the data asset to perform labeling.
  /// [incrementalDataRefresh] Indicates whether to enable incremental data refresh.
  new({this.dataId, pulumi.Input<String?>? incrementalDataRefresh})
    : incrementalDataRefresh =
          incrementalDataRefresh ?? pulumi.Input.fromValue('Disabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataId': ?dataId,
      'incrementalDataRefresh': ?incrementalDataRefresh,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataId: pulumi.decodeOptionalInput(map['dataId'], pulumi.decodeString),
      incrementalDataRefresh: pulumi.decodeOptionalInput(
        map['incrementalDataRefresh'],
        pulumi.decodeString,
      ),
    );
  }
}
