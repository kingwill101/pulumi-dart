// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UsagePlanQuotaSettings({
  /// Maximum number of requests that can be made in a given time period.
  required final pulumi.Input<int> limit,

  /// Number of requests subtracted from the given limit in the initial time period.
  final pulumi.Input<int?>? offset,

  /// Time period in which the limit applies. Valid values are `DAY`, `WEEK`, or `MONTH`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> period,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'limit': limit,
      'offset': ?offset,
      'period': period,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      limit: pulumi.decodeInput(map['limit'], pulumi.decodeInt),
      offset: pulumi.decodeOptionalInput(map['offset'], pulumi.decodeInt),
      period: pulumi.decodeInput(map['period'], pulumi.decodeString),
    );
  }
}
