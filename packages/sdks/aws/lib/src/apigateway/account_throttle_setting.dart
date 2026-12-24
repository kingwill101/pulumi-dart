// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountThrottleSetting({
  /// Absolute maximum number of times API Gateway allows the API to be called per second.
  required final pulumi.Input<int> burstLimit,

  /// Number of times API Gateway allows the API to be called per second on average.
  required final pulumi.Input<double> rateLimit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'burstLimit': burstLimit, 'rateLimit': rateLimit};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      burstLimit: pulumi.decodeInput(map['burstLimit'], pulumi.decodeInt),
      rateLimit: pulumi.decodeInput(map['rateLimit'], pulumi.decodeNumber),
    );
  }
}
