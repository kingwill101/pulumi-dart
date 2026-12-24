// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AppLinkMember fully managed upgrade profile
class const FullyManagedUpgradeProfile({
  /// Release channel
  required final pulumi.Input<dynamic> releaseChannel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'releaseChannel': releaseChannel};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      releaseChannel: pulumi.decodeInput(
        map['releaseChannel'],
        (value) => value,
      ),
    );
  }
}
