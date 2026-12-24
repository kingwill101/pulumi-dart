// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTargetGroupStickiness({
  required final pulumi.Input<int> cookieDuration,
  required final pulumi.Input<String> cookieName,
  required final pulumi.Input<bool> enabled,
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cookieDuration': cookieDuration,
      'cookieName': cookieName,
      'enabled': enabled,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cookieDuration: pulumi.decodeInput(
        map['cookieDuration'],
        pulumi.decodeInt,
      ),
      cookieName: pulumi.decodeInput(map['cookieName'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
