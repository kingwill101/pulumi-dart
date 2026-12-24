// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workteam_worker_access_configuration_s3_presign_iam_policy_constraints.dart';

class const WorkteamWorkerAccessConfigurationS3Presign({
  /// Use this parameter to specify the allowed request source. Possible sources are either SourceIp or VpcSourceIp. see IAM Policy Constraints details below.
  final pulumi.Input<
    WorkteamWorkerAccessConfigurationS3PresignIamPolicyConstraints?
  >?
  iamPolicyConstraints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iamPolicyConstraints':
          ?pulumi.Input.mapOptionalInputValue<
            WorkteamWorkerAccessConfigurationS3PresignIamPolicyConstraints,
            Map<String, dynamic>
          >(iamPolicyConstraints, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iamPolicyConstraints: pulumi.decodeOptionalObjectInput(
        map['iamPolicyConstraints'],
        WorkteamWorkerAccessConfigurationS3PresignIamPolicyConstraints.fromMap,
      ),
    );
  }
}
