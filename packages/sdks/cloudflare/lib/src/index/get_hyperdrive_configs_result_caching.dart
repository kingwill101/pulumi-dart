// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetHyperdriveConfigsResultCaching({
  /// Defines whether caching is disabled.
  required final pulumi.Input<bool> disabled,

  /// Defines the maximum duration (in seconds) items persist in the cache.
  required final pulumi.Input<int> maxAge,

  /// Defines the number of seconds the cache may serve a stale response.
  required final pulumi.Input<int> staleWhileRevalidate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabled': disabled,
      'maxAge': maxAge,
      'staleWhileRevalidate': staleWhileRevalidate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabled: pulumi.decodeInput(map['disabled'], pulumi.decodeBool),
      maxAge: pulumi.decodeInput(map['maxAge'], pulumi.decodeInt),
      staleWhileRevalidate: pulumi.decodeInput(
        map['staleWhileRevalidate'],
        pulumi.decodeInt,
      ),
    );
  }
}
