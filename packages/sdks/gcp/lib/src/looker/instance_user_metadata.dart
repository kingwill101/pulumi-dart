// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceUserMetadata({
  /// Number of additional Developer Users to allocate to the Looker Instance.
  final pulumi.Input<int?>? additionalDeveloperUserCount,

  /// Number of additional Standard Users to allocate to the Looker Instance.
  final pulumi.Input<int?>? additionalStandardUserCount,

  /// Number of additional Viewer Users to allocate to the Looker Instance.
  final pulumi.Input<int?>? additionalViewerUserCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalDeveloperUserCount': ?additionalDeveloperUserCount,
      'additionalStandardUserCount': ?additionalStandardUserCount,
      'additionalViewerUserCount': ?additionalViewerUserCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalDeveloperUserCount: pulumi.decodeOptionalInput(
        map['additionalDeveloperUserCount'],
        pulumi.decodeInt,
      ),
      additionalStandardUserCount: pulumi.decodeOptionalInput(
        map['additionalStandardUserCount'],
        pulumi.decodeInt,
      ),
      additionalViewerUserCount: pulumi.decodeOptionalInput(
        map['additionalViewerUserCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
