// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceStatusSchedulingResponseComputeBeta({
  /// Time in future when the instance will be terminated in RFC3339 text format.
  required final pulumi.Input<String> terminationTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'terminationTimestamp': terminationTimestamp};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      terminationTimestamp: pulumi.decodeInput(
        map['terminationTimestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
