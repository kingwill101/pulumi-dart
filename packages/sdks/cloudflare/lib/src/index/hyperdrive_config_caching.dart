// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HyperdriveConfigCaching({
  final pulumi.Input<bool?>? disabled,

  /// Specify the maximum duration (in seconds) items should persist in the cache. Defaults to 60 seconds if not specified.
  final pulumi.Input<int?>? maxAge,

  /// Specify the number of seconds the cache may serve a stale response. Defaults to 15 seconds if not specified.
  final pulumi.Input<int?>? staleWhileRevalidate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabled': ?disabled,
      'maxAge': ?maxAge,
      'staleWhileRevalidate': ?staleWhileRevalidate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      maxAge: pulumi.decodeOptionalInput(map['maxAge'], pulumi.decodeInt),
      staleWhileRevalidate: pulumi.decodeOptionalInput(
        map['staleWhileRevalidate'],
        pulumi.decodeInt,
      ),
    );
  }
}
