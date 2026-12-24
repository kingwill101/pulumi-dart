// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_reference_response.dart';

/// The JSON object that contains the properties of the origin authentication settings.
class const OriginAuthenticationPropertiesResponse({
  /// The scope used when requesting token from Microsoft Entra. For example, for Azure Blob Storage, scope could be "https://storage.azure.com/.default".
  final pulumi.Input<String?>? scope,

  /// The type of the authentication for the origin.
  final pulumi.Input<String?>? type,

  /// The user assigned managed identity to use for the origin authentication if type is UserAssignedIdentity.
  final pulumi.Input<ResourceReferenceResponse?>? userAssignedIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scope': ?scope,
      'type': ?type,
      'userAssignedIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceReferenceResponse,
            Map<String, dynamic>
          >(userAssignedIdentity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      userAssignedIdentity: pulumi.decodeOptionalObjectInput(
        map['userAssignedIdentity'],
        ResourceReferenceResponse.fromMap,
      ),
    );
  }
}
