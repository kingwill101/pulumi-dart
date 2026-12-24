// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_model_response.dart';

/// VMware fabric agent model custom properties.
class const VMwareFabricAgentModelCustomPropertiesResponse({
  /// Gets or sets the BIOS Id of the fabric agent machine.
  required final pulumi.Input<String> biosId,

  /// Discriminator property for FabricAgentModelCustomProperties.
  /// Expected value is 'VMware'.
  required final pulumi.Input<String> instanceType,

  /// Identity model.
  required final pulumi.Input<IdentityModelResponse> marsAuthenticationIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'biosId': biosId,
      'instanceType': instanceType,
      'marsAuthenticationIdentity':
          pulumi.Input.mapInputValue<
            IdentityModelResponse,
            Map<String, dynamic>
          >(marsAuthenticationIdentity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      biosId: pulumi.decodeInput(map['biosId'], pulumi.decodeString),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      marsAuthenticationIdentity: pulumi.decodeObjectInput(
        map['marsAuthenticationIdentity'],
        IdentityModelResponse.fromMap,
      ),
    );
  }
}
