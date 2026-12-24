// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The policy used to clean up unused versions. When the policy is not specified explicitly, the default unused application versions to keep will be 3.
class const ApplicationTypeVersionsCleanupPolicyResponse({
  /// Number of unused versions per application type to keep.
  required final pulumi.Input<int> maxUnusedVersionsToKeep,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxUnusedVersionsToKeep': maxUnusedVersionsToKeep,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxUnusedVersionsToKeep: pulumi.decodeInput(
        map['maxUnusedVersionsToKeep'],
        pulumi.decodeInt,
      ),
    );
  }
}
