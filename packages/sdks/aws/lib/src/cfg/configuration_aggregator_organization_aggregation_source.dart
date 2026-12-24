// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigurationAggregatorOrganizationAggregationSource({
  /// If true, aggregate existing AWS Config regions and future regions.
  final pulumi.Input<bool?>? allRegions,

  /// List of source regions being aggregated.
  final pulumi.Input<List<String>?>? regions,

  /// ARN of the IAM role used to retrieve AWS Organization details associated with the aggregator account.
  ///
  /// Either `regions` or `allRegions` (as true) must be specified.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allRegions': ?allRegions,
      'regions': ?regions,
      'roleArn': roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allRegions: pulumi.decodeOptionalInput(
        map['allRegions'],
        pulumi.decodeBool,
      ),
      regions: pulumi.decodeOptionalInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
