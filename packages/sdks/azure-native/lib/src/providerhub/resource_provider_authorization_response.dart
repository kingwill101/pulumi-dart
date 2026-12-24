// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_provider_authorization_managed_by_authorization_response.dart';
import 'third_party_extension_response.dart';

class const ResourceProviderAuthorizationResponse({
  /// The allowed third party extensions.
  final pulumi.Input<List<ThirdPartyExtensionResponse>?>?
  allowedThirdPartyExtensions,

  /// The application id.
  final pulumi.Input<String?>? applicationId,

  /// The grouping tag.
  final pulumi.Input<String?>? groupingTag,

  /// Managed by authorization.
  final pulumi.Input<
    ResourceProviderAuthorizationManagedByAuthorizationResponse?
  >?
  managedByAuthorization,

  /// The managed by role definition id.
  final pulumi.Input<String?>? managedByRoleDefinitionId,

  /// The role definition id.
  final pulumi.Input<String?>? roleDefinitionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedThirdPartyExtensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ThirdPartyExtensionResponse>,
            List<Map<String, dynamic>>
          >(
            allowedThirdPartyExtensions,
            (value) =>
                pulumi.Input.encodeList<
                  ThirdPartyExtensionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'applicationId': ?applicationId,
      'groupingTag': ?groupingTag,
      'managedByAuthorization':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceProviderAuthorizationManagedByAuthorizationResponse,
            Map<String, dynamic>
          >(managedByAuthorization, (value) => value.toMap()),
      'managedByRoleDefinitionId': ?managedByRoleDefinitionId,
      'roleDefinitionId': ?roleDefinitionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedThirdPartyExtensions: pulumi.decodeOptionalInput(
        map['allowedThirdPartyExtensions'],
        (value) =>
            pulumi.decodeObjectList(value, ThirdPartyExtensionResponse.fromMap),
      ),
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      groupingTag: pulumi.decodeOptionalInput(
        map['groupingTag'],
        pulumi.decodeString,
      ),
      managedByAuthorization: pulumi.decodeOptionalObjectInput(
        map['managedByAuthorization'],
        ResourceProviderAuthorizationManagedByAuthorizationResponse.fromMap,
      ),
      managedByRoleDefinitionId: pulumi.decodeOptionalInput(
        map['managedByRoleDefinitionId'],
        pulumi.decodeString,
      ),
      roleDefinitionId: pulumi.decodeOptionalInput(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
    );
  }
}
