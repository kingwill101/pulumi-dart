// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of the disk for which update is pending.
class const PropertyUpdatesInProgressResponse({
  /// The target performance tier of the disk if a tier change operation is in progress.
  final pulumi.Input<String?>? targetTier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'targetTier': ?targetTier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetTier: pulumi.decodeOptionalInput(
        map['targetTier'],
        pulumi.decodeString,
      ),
    );
  }
}
