// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tag_filter_response.dart';

/// Definition of MetricsConfiguration
class const MetricsConfigurationResponse({
  /// The access point that was used while performing operations on the object. The metrics configuration only includes objects that meet the filter's criteria.
  final pulumi.Input<String?>? accessPointArn,

  /// The ID used to identify the metrics configuration. This can be any value you choose that helps you identify your metrics configuration.
  final pulumi.Input<String?>? id,

  /// The prefix that an object must have to be included in the metrics results.
  final pulumi.Input<String?>? prefix,

  /// Specifies a list of tag filters to use as a metrics configuration filter. The metrics configuration includes only objects that meet the filter's criteria.
  final pulumi.Input<List<TagFilterResponse>?>? tagFilters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPointArn': ?accessPointArn,
      'id': ?id,
      'prefix': ?prefix,
      'tagFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagFilterResponse>,
            List<Map<String, dynamic>>
          >(
            tagFilters,
            (value) =>
                pulumi.Input.encodeList<
                  TagFilterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPointArn: pulumi.decodeOptionalInput(
        map['accessPointArn'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      tagFilters: pulumi.decodeOptionalInput(
        map['tagFilters'],
        (value) => pulumi.decodeObjectList(value, TagFilterResponse.fromMap),
      ),
    );
  }
}
