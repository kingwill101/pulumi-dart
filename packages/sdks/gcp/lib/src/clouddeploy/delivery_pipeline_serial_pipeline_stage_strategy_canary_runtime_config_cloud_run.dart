// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeliveryPipelineSerialPipelineStageStrategyCanaryRuntimeConfigCloudRun({
  /// Whether Cloud Deploy should update the traffic stanza in a Cloud Run Service on the user's behalf to facilitate traffic splitting. This is required to be true for CanaryDeployments, but optional for CustomCanaryDeployments.
  final pulumi.Input<bool?>? automaticTrafficControl,

  /// Optional. A list of tags that are added to the canary revision while the canary phase is in progress.
  final pulumi.Input<List<String>?>? canaryRevisionTags,

  /// Optional. A list of tags that are added to the prior revision while the canary phase is in progress.
  final pulumi.Input<List<String>?>? priorRevisionTags,

  /// Optional. A list of tags that are added to the final stable revision when the stable phase is applied.
  final pulumi.Input<List<String>?>? stableRevisionTags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticTrafficControl': ?automaticTrafficControl,
      'canaryRevisionTags': ?canaryRevisionTags,
      'priorRevisionTags': ?priorRevisionTags,
      'stableRevisionTags': ?stableRevisionTags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticTrafficControl: pulumi.decodeOptionalInput(
        map['automaticTrafficControl'],
        pulumi.decodeBool,
      ),
      canaryRevisionTags: pulumi.decodeOptionalInput(
        map['canaryRevisionTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      priorRevisionTags: pulumi.decodeOptionalInput(
        map['priorRevisionTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      stableRevisionTags: pulumi.decodeOptionalInput(
        map['stableRevisionTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
