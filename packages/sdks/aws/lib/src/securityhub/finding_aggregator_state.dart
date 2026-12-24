// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering FindingAggregator resources.
class const FindingAggregatorState({
  /// ARN of the Security Hub finding aggregator.
  final pulumi.Input<String?>? arn,

  /// Indicates whether to aggregate findings from all of the available Regions or from a specified list. The options are `ALL_REGIONS`, `ALL_REGIONS_EXCEPT_SPECIFIED`, `SPECIFIED_REGIONS` or `NO_REGIONS`. When `ALL_REGIONS` or `ALL_REGIONS_EXCEPT_SPECIFIED` are used, Security Hub will automatically aggregate findings from new Regions as Security Hub supports them and you opt into them.
  final pulumi.Input<String?>? linkingMode,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of regions to include or exclude (required if `linkingMode` is set to `ALL_REGIONS_EXCEPT_SPECIFIED` or `SPECIFIED_REGIONS`)
  final pulumi.Input<List<String>?>? specifiedRegions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'linkingMode': ?linkingMode,
      'region': ?region,
      'specifiedRegions': ?specifiedRegions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      linkingMode: pulumi.decodeOptionalInput(
        map['linkingMode'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      specifiedRegions: pulumi.decodeOptionalInput(
        map['specifiedRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
