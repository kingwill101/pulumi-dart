// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceStatusLastInstanceTerminationDetailsResponse({
  /// Reason for termination
  required final pulumi.Input<String> terminationReason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'terminationReason': terminationReason};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      terminationReason: pulumi.decodeInput(
        map['terminationReason'],
        pulumi.decodeString,
      ),
    );
  }
}
