// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of AccelerateConfiguration
class const AccelerateConfiguration({
  /// Specifies the transfer acceleration status of the bucket.
  final pulumi.Input<dynamic>? accelerationStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accelerationStatus': ?accelerationStatus};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accelerationStatus: pulumi.decodeOptionalInput(
        map['accelerationStatus'],
        (value) => value,
      ),
    );
  }
}
