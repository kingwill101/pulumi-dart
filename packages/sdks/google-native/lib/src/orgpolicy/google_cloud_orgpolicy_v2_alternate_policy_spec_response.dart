// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_orgpolicy_v2_policy_spec_response.dart';

/// Similar to PolicySpec but with an extra 'launch' field for launch reference. The PolicySpec here is specific for dry-run/darklaunch.
class const GoogleCloudOrgpolicyV2AlternatePolicySpecResponse({
  /// Reference to the launch that will be used while audit logging and to control the launch. Should be set only in the alternate policy.
  required final pulumi.Input<String> launch,

  /// Specify constraint for configurations of Google Cloud resources.
  required final pulumi.Input<GoogleCloudOrgpolicyV2PolicySpecResponse> spec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'launch': launch,
      'spec':
          pulumi.Input.mapInputValue<
            GoogleCloudOrgpolicyV2PolicySpecResponse,
            Map<String, dynamic>
          >(spec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      launch: pulumi.decodeInput(map['launch'], pulumi.decodeString),
      spec: pulumi.decodeObjectInput(
        map['spec'],
        GoogleCloudOrgpolicyV2PolicySpecResponse.fromMap,
      ),
    );
  }
}
