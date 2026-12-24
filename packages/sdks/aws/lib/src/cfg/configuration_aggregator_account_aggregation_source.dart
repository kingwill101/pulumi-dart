// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigurationAggregatorAccountAggregationSource({
  /// List of 12-digit account IDs of the account(s) being aggregated.
  required final pulumi.Input<List<String>> accountIds,

  /// If true, aggregate existing AWS Config regions and future regions.
  final pulumi.Input<bool?>? allRegions,

  /// List of source regions being aggregated.
  ///
  /// Either `regions` or `allRegions` (as true) must be specified.
  final pulumi.Input<List<String>?>? regions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountIds': accountIds,
      'allRegions': ?allRegions,
      'regions': ?regions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountIds: pulumi.decodeInput(
        map['accountIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allRegions: pulumi.decodeOptionalInput(
        map['allRegions'],
        pulumi.decodeBool,
      ),
      regions: pulumi.decodeOptionalInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
