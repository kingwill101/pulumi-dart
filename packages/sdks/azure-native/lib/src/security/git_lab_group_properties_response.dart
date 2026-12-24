// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GitLab Group properties.
class const GitLabGroupPropertiesResponse({
  /// Gets or sets the human readable fully-qualified name of the Group object.
  ///
  /// This contains the entire namespace hierarchy as seen on GitLab UI where namespaces are separated by the '/' character.
  required final pulumi.Input<String> fullyQualifiedFriendlyName,

  /// Gets or sets the fully-qualified name of the Group object.
  ///
  /// This contains the entire namespace hierarchy where namespaces are separated by the '$' character.
  required final pulumi.Input<String> fullyQualifiedName,

  /// Details about resource onboarding status across all connectors.
  ///
  /// OnboardedByOtherConnector - this resource has already been onboarded to another connector. This is only applicable to top-level resources.
  /// Onboarded - this resource has already been onboarded by the specified connector.
  /// NotOnboarded - this resource has not been onboarded to any connector.
  /// NotApplicable - the onboarding state is not applicable to the current endpoint.
  final pulumi.Input<String?>? onboardingState,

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

  /// Gets or sets the url of the GitLab Group.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fullyQualifiedFriendlyName': fullyQualifiedFriendlyName,
      'fullyQualifiedName': fullyQualifiedName,
      'onboardingState': ?onboardingState,
      'provisioningState': ?provisioningState,
      'provisioningStatusMessage': provisioningStatusMessage,
      'provisioningStatusUpdateTimeUtc': provisioningStatusUpdateTimeUtc,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fullyQualifiedFriendlyName: pulumi.decodeInput(
        map['fullyQualifiedFriendlyName'],
        pulumi.decodeString,
      ),
      fullyQualifiedName: pulumi.decodeInput(
        map['fullyQualifiedName'],
        pulumi.decodeString,
      ),
      onboardingState: pulumi.decodeOptionalInput(
        map['onboardingState'],
        pulumi.decodeString,
      ),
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
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
