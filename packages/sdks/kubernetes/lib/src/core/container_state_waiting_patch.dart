// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ContainerStateWaiting is a waiting state of a container.
class const ContainerStateWaitingPatch({
  /// Message regarding why the container is not yet running.
  final pulumi.Input<String?>? message,

  /// (brief) reason the container is not yet running.
  final pulumi.Input<String?>? reason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'message': ?message, 'reason': ?reason};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      reason: pulumi.decodeOptionalInput(map['reason'], pulumi.decodeString),
    );
  }
}
