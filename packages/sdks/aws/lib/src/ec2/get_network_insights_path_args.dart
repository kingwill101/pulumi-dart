// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_insights_path_filter.dart';

/// {@template pulumi_ec2_get_network_insights_path_get_network_insights_path_args_doc}
/// Arguments for getNetworkInsightsPath.
/// {@endtemplate}
/// {@macro pulumi_ec2_get_network_insights_path_get_network_insights_path_args_doc}
class const GetNetworkInsightsPathArgs({
  /// Configuration block(s) for filtering. Detailed below.
  ///
  /// The arguments of this data source act as filters for querying the available
  /// Network Insights Paths. The given filters must match exactly one Network Insights Path
  /// whose data will be exported as attributes.
  final pulumi.Input<List<GetNetworkInsightsPathFilter>?>? filters,

  /// ID of the Network Insights Path to select.
  final pulumi.Input<String?>? networkInsightsPathId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags assigned to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetNetworkInsightsPathFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetNetworkInsightsPathFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkInsightsPathId': ?networkInsightsPathId,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsPathFilter.fromMap,
        ),
      ),
      networkInsightsPathId: pulumi.decodeOptionalInput(
        map['networkInsightsPathId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
