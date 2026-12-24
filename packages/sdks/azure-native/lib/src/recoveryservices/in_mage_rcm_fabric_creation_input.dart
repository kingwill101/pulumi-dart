// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_provider_input.dart';

/// InMageRcm fabric provider specific settings.
class const InMageRcmFabricCreationInput({
  /// Gets the class type.
  /// Expected value is 'InMageRcm'.
  required final pulumi.Input<String> instanceType,

  /// The ARM Id of the physical site.
  required final pulumi.Input<String> physicalSiteId,

  /// The identity provider input for source agent authentication.
  required final pulumi.Input<IdentityProviderInput> sourceAgentIdentity,

  /// The ARM Id of the VMware site.
  required final pulumi.Input<String> vmwareSiteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceType': instanceType,
      'physicalSiteId': physicalSiteId,
      'sourceAgentIdentity':
          pulumi.Input.mapInputValue<
            IdentityProviderInput,
            Map<String, dynamic>
          >(sourceAgentIdentity, (value) => value.toMap()),
      'vmwareSiteId': vmwareSiteId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      physicalSiteId: pulumi.decodeInput(
        map['physicalSiteId'],
        pulumi.decodeString,
      ),
      sourceAgentIdentity: pulumi.decodeObjectInput(
        map['sourceAgentIdentity'],
        IdentityProviderInput.fromMap,
      ),
      vmwareSiteId: pulumi.decodeInput(
        map['vmwareSiteId'],
        pulumi.decodeString,
      ),
    );
  }
}
