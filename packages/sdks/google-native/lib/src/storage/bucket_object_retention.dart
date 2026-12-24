// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A collection of object level retention parameters.
class const BucketObjectRetention({
  /// The bucket's object retention mode, can only be Unlocked or Locked.
  final pulumi.Input<String?>? mode,

  /// A time in RFC 3339 format until which object retention protects this object.
  final pulumi.Input<String?>? retainUntilTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': ?mode,
      'retainUntilTime': ?retainUntilTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      retainUntilTime: pulumi.decodeOptionalInput(
        map['retainUntilTime'],
        pulumi.decodeString,
      ),
    );
  }
}
