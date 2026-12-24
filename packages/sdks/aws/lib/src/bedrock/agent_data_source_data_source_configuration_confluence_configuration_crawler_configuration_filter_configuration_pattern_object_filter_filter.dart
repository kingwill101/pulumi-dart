// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentDataSourceDataSourceConfigurationConfluenceConfigurationCrawlerConfigurationFilterConfigurationPatternObjectFilterFilter({
  /// One or more exclusion regular expression patterns to exclude object types that match the pattern.
  final pulumi.Input<List<String>?>? exclusionFilters,

  /// One or more inclusion regular expression patterns to include object types that match the pattern.
  final pulumi.Input<List<String>?>? inclusionFilters,

  /// Object type or content type of the data source.
  required final pulumi.Input<String> objectType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclusionFilters': ?exclusionFilters,
      'inclusionFilters': ?inclusionFilters,
      'objectType': objectType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclusionFilters: pulumi.decodeOptionalInput(
        map['exclusionFilters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      inclusionFilters: pulumi.decodeOptionalInput(
        map['inclusionFilters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
    );
  }
}
