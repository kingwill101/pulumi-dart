// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OntapVolumeAggregateConfiguration({
  /// Names of the aggregates on which the volume will be created. Each aggregate needs to be in the format aggrX where X is the number of the aggregate.
  final pulumi.Input<List<String>?>? aggregates,

  /// Number of constituents within the FlexGroup per storage aggregate. the default value is `8`.
  final pulumi.Input<int?>? constituentsPerAggregate,

  /// Total amount of constituents for a `FLEXGROUP` volume. This would equal constituentsPerAggregate x aggregates.
  final pulumi.Input<int?>? totalConstituents,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregates': ?aggregates,
      'constituentsPerAggregate': ?constituentsPerAggregate,
      'totalConstituents': ?totalConstituents,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregates: pulumi.decodeOptionalInput(
        map['aggregates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      constituentsPerAggregate: pulumi.decodeOptionalInput(
        map['constituentsPerAggregate'],
        pulumi.decodeInt,
      ),
      totalConstituents: pulumi.decodeOptionalInput(
        map['totalConstituents'],
        pulumi.decodeInt,
      ),
    );
  }
}
