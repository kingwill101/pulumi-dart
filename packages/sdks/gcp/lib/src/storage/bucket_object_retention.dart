// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketObjectRetention({
  /// The retention policy mode. Either `Locked` or `Unlocked`.
  required final pulumi.Input<String> mode,

  /// The time to retain the object until in RFC 3339 format, for example 2012-11-15T16:19:00.094Z.
  ///
  /// &lt;a name="nestedContexts"&gt;&lt;/a&gt; The `contexts` block supports -
  required final pulumi.Input<String> retainUntilTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mode': mode, 'retainUntilTime': retainUntilTime};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      retainUntilTime: pulumi.decodeInput(
        map['retainUntilTime'],
        pulumi.decodeString,
      ),
    );
  }
}
