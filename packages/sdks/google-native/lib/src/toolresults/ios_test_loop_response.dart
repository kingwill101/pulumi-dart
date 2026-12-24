// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A game loop test of an iOS application.
class const IosTestLoopResponse({
  /// Bundle ID of the app.
  required final pulumi.Input<String> bundleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bundleId': bundleId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bundleId: pulumi.decodeInput(map['bundleId'], pulumi.decodeString),
    );
  }
}
