// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A game loop test of an iOS application.
class const IosTestLoop({
  /// Bundle ID of the app.
  final pulumi.Input<String?>? bundleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bundleId': ?bundleId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bundleId: pulumi.decodeOptionalInput(
        map['bundleId'],
        pulumi.decodeString,
      ),
    );
  }
}
