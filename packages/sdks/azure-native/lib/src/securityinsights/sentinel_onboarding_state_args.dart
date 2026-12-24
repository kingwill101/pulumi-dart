// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_sentinel_onboarding_state_args_doc}
/// The set of arguments for SentinelOnboardingState.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_sentinel_onboarding_state_args_doc}
class const SentinelOnboardingStateArgs({
  /// Flag that indicates the status of the CMK setting
  final pulumi.Input<bool?>? customerManagedKey,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The Sentinel onboarding state name. Supports - default
  final pulumi.Input<String?>? sentinelOnboardingStateName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerManagedKey': ?customerManagedKey,
      'resourceGroupName': resourceGroupName,
      'sentinelOnboardingStateName': ?sentinelOnboardingStateName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerManagedKey: pulumi.decodeOptionalInput(
        map['customerManagedKey'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sentinelOnboardingStateName: pulumi.decodeOptionalInput(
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
