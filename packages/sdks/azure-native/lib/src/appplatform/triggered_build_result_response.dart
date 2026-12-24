// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The build result triggered by a build
class const TriggeredBuildResultResponse({
  /// The unique build id of this build result
  final pulumi.Input<String?>? id,

  /// The container image of this build result
  final pulumi.Input<String?>? image,

  /// The last transition reason of this build result
  final pulumi.Input<String?>? lastTransitionReason,

  /// The last transition status of this build result
  final pulumi.Input<String?>? lastTransitionStatus,

  /// The last transition time of this build result
  final pulumi.Input<String?>? lastTransitionTime,

  /// The provisioning state of this build result
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'image': ?image,
      'lastTransitionReason': ?lastTransitionReason,
      'lastTransitionStatus': ?lastTransitionStatus,
      'lastTransitionTime': ?lastTransitionTime,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      lastTransitionReason: pulumi.decodeOptionalInput(
        map['lastTransitionReason'],
        pulumi.decodeString,
      ),
      lastTransitionStatus: pulumi.decodeOptionalInput(
        map['lastTransitionStatus'],
        pulumi.decodeString,
      ),
      lastTransitionTime: pulumi.decodeOptionalInput(
        map['lastTransitionTime'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
