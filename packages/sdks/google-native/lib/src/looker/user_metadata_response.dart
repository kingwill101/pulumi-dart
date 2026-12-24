// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata about users for a Looker instance.
class const UserMetadataResponse({
  /// Optional. The number of additional developer users the instance owner has purchased.
  required final pulumi.Input<int> additionalDeveloperUserCount,

  /// Optional. The number of additional standard users the instance owner has purchased.
  required final pulumi.Input<int> additionalStandardUserCount,

  /// Optional. The number of additional viewer users the instance owner has purchased.
  required final pulumi.Input<int> additionalViewerUserCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalDeveloperUserCount': additionalDeveloperUserCount,
      'additionalStandardUserCount': additionalStandardUserCount,
      'additionalViewerUserCount': additionalViewerUserCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalDeveloperUserCount: pulumi.decodeInput(
        map['additionalDeveloperUserCount'],
        pulumi.decodeInt,
      ),
      additionalStandardUserCount: pulumi.decodeInput(
        map['additionalStandardUserCount'],
        pulumi.decodeInt,
      ),
      additionalViewerUserCount: pulumi.decodeInput(
        map['additionalViewerUserCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
