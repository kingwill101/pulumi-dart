// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listFeatureSubscription.
class const ListFeatureSubscriptionResult({
  /// Features with enabled status
  final Map<String, bool>? features,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'features': ?features};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      features: pulumi.decodeOptional(
        map['features'],
        (value) => pulumi.decodeMap(value, pulumi.decodeBool),
      ),
    );
  }
}
