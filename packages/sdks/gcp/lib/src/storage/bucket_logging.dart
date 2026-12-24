// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketLogging({
  /// The bucket that will receive log objects.
  required final pulumi.Input<String> logBucket,

  /// The object prefix for log objects. If it's not provided,
  /// by default GCS sets this to this bucket's name.
  final pulumi.Input<String?>? logObjectPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logBucket': logBucket,
      'logObjectPrefix': ?logObjectPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logBucket: pulumi.decodeInput(map['logBucket'], pulumi.decodeString),
      logObjectPrefix: pulumi.decodeOptionalInput(
        map['logObjectPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
