// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_community_get_community_training_args_doc}
/// Arguments for getCommunityTraining.
/// {@endtemplate}
/// {@macro pulumi_community_get_community_training_args_doc}
class const GetCommunityTrainingArgs({
  /// The name of the Community Training Resource
  required final pulumi.Input<String> communityTrainingName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'communityTrainingName': communityTrainingName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      communityTrainingName: pulumi.decodeInput(
        map['communityTrainingName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
