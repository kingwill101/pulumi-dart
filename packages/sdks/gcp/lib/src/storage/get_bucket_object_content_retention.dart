// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBucketObjectContentRetention({
  /// The object retention mode. Supported values include: "Unlocked", "Locked".
  required final pulumi.Input<String> mode,

  /// Time in RFC 3339 (e.g. 2030-01-01T02:03:04Z) until which object retention protects this object.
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
