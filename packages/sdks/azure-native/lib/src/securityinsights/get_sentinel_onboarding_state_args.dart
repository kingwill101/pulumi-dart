// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_get_sentinel_onboarding_state_args_doc}
/// Arguments for getSentinelOnboardingState.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_get_sentinel_onboarding_state_args_doc}
class const GetSentinelOnboardingStateArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The Sentinel onboarding state name. Supports - default
  required final pulumi.Input<String> sentinelOnboardingStateName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'sentinelOnboardingStateName': sentinelOnboardingStateName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sentinelOnboardingStateName: pulumi.decodeInput(
        map['sentinelOnboardingStateName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
