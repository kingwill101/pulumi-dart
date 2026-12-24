// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppProductionBranch({
  /// Branch name for the production branch.
  final pulumi.Input<String?>? branchName,

  /// Last deploy time of the production branch.
  final pulumi.Input<String?>? lastDeployTime,

  /// Status of the production branch.
  final pulumi.Input<String?>? status,

  /// Thumbnail URL for the production branch.
  final pulumi.Input<String?>? thumbnailUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branchName': ?branchName,
      'lastDeployTime': ?lastDeployTime,
      'status': ?status,
      'thumbnailUrl': ?thumbnailUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branchName: pulumi.decodeOptionalInput(
        map['branchName'],
        pulumi.decodeString,
      ),
      lastDeployTime: pulumi.decodeOptionalInput(
        map['lastDeployTime'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      thumbnailUrl: pulumi.decodeOptionalInput(
        map['thumbnailUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
