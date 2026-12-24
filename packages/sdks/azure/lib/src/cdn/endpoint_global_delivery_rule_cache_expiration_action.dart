// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointGlobalDeliveryRuleCacheExpirationAction({
  /// The behavior of the cache. Valid values are `BypassCache`, `Override` and `SetIfMissing`.
  required final pulumi.Input<String> behavior,

  /// Duration of the cache. Only allowed when `behavior` is set to `Override` or `SetIfMissing`. Format: `[d.]hh:mm:ss`
  final pulumi.Input<String?>? duration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'behavior': behavior, 'duration': ?duration};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      behavior: pulumi.decodeInput(map['behavior'], pulumi.decodeString),
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeString,
      ),
    );
  }
}
