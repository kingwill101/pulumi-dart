// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration used for a Replay.
class const GoogleCloudPolicysimulatorV1alphaReplayConfigResponse({
  /// The logs to use as input for the Replay.
  required final pulumi.Input<String> logSource,

  /// A mapping of the resources that you want to simulate policies for and the policies that you want to simulate. Keys are the full resource names for the resources. For example, `//cloudresourcemanager.googleapis.com/projects/my-project`. For examples of full resource names for Google Cloud services, see https://cloud.google.com/iam/help/troubleshooter/full-resource-names. Values are Policy objects representing the policies that you want to simulate. Replays automatically take into account any IAM policies inherited through the resource hierarchy, and any policies set on descendant resources. You do not need to include these policies in the policy overlay.
  required final pulumi.Input<Map<String, String>> policyOverlay,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logSource': logSource,
      'policyOverlay': policyOverlay,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logSource: pulumi.decodeInput(map['logSource'], pulumi.decodeString),
      policyOverlay: pulumi.decodeInput(
        map['policyOverlay'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
