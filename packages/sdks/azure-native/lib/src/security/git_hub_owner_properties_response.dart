// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GitHub Owner properties.
class const GitHubOwnerPropertiesResponse({
  /// Gets or sets internal GitHub id.
  required final pulumi.Input<String> gitHubInternalId,

  /// Details about resource onboarding status across all connectors.
  ///
  /// OnboardedByOtherConnector - this resource has already been onboarded to another connector. This is only applicable to top-level resources.
  /// Onboarded - this resource has already been onboarded by the specified connector.
  /// NotOnboarded - this resource has not been onboarded to any connector.
  /// NotApplicable - the onboarding state is not applicable to the current endpoint.
  final pulumi.Input<String?>? onboardingState,

  /// Gets or sets GitHub Owner url.
  required final pulumi.Input<String> ownerUrl,

  /// The provisioning state of the resource.
  ///
  /// Pending - Provisioning pending.
  /// Failed - Provisioning failed.
  /// Succeeded - Successful provisioning.
  /// Canceled - Provisioning canceled.
  /// PendingDeletion - Deletion pending.
  /// DeletionSuccess - Deletion successful.
  /// DeletionFailure - Deletion failure.
  final pulumi.Input<String?>? provisioningState,

  /// Gets or sets resource status message.
  required final pulumi.Input<String> provisioningStatusMessage,

  /// Gets or sets time when resource was last checked.
  required final pulumi.Input<String> provisioningStatusUpdateTimeUtc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gitHubInternalId': gitHubInternalId,
      'onboardingState': ?onboardingState,
      'ownerUrl': ownerUrl,
      'provisioningState': ?provisioningState,
      'provisioningStatusMessage': provisioningStatusMessage,
      'provisioningStatusUpdateTimeUtc': provisioningStatusUpdateTimeUtc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gitHubInternalId: pulumi.decodeInput(
        map['gitHubInternalId'],
        pulumi.decodeString,
      ),
      onboardingState: pulumi.decodeOptionalInput(
        map['onboardingState'],
        pulumi.decodeString,
      ),
      ownerUrl: pulumi.decodeInput(map['ownerUrl'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      provisioningStatusMessage: pulumi.decodeInput(
        map['provisioningStatusMessage'],
        pulumi.decodeString,
      ),
      provisioningStatusUpdateTimeUtc: pulumi.decodeInput(
        map['provisioningStatusUpdateTimeUtc'],
        pulumi.decodeString,
      ),
    );
  }
}
