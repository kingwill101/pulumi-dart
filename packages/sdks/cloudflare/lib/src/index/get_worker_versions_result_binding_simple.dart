// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkerVersionsResultBindingSimple({
  /// The limit (requests per period).
  required final pulumi.Input<double> limit,

  /// Duration in seconds to apply the mitigation action after the rate limit is exceeded. Valid values are 0 (disabled), 10, or multiples of 60 up to 86400. Must be greater than or equal to the period when non-zero.
  required final pulumi.Input<int> mitigationTimeout,

  /// The period in seconds.
  required final pulumi.Input<int> period,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'limit': limit,
      'mitigationTimeout': mitigationTimeout,
      'period': period,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      limit: pulumi.decodeInput(map['limit'], pulumi.decodeNumber),
      mitigationTimeout: pulumi.decodeInput(
        map['mitigationTimeout'],
        pulumi.decodeInt,
      ),
      period: pulumi.decodeInput(map['period'], pulumi.decodeInt),
    );
  }
}
