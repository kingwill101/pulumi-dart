// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'provider_hub_metadata_provider_authentication.dart';
import 'provider_hub_metadata_third_party_provider_authorization.dart';
import 'resource_provider_authorization.dart';

/// The provider hub metadata.
class const ProviderRegistrationPropertiesProviderHubMetadata({
  /// The direct RP role definition id.
  final pulumi.Input<String?>? directRpRoleDefinitionId,

  /// The global async operation resource type name.
  final pulumi.Input<String?>? globalAsyncOperationResourceTypeName,

  /// The provider authentication.
  final pulumi.Input<ProviderHubMetadataProviderAuthentication?>?
  providerAuthentication,

  /// The provider authorizations.
  final pulumi.Input<List<ResourceProviderAuthorization>?>?
  providerAuthorizations,

  /// The regional async operation resource type name.
  final pulumi.Input<String?>? regionalAsyncOperationResourceTypeName,

  /// The third party provider authorization.
  final pulumi.Input<ProviderHubMetadataThirdPartyProviderAuthorization?>?
  thirdPartyProviderAuthorization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'directRpRoleDefinitionId': ?directRpRoleDefinitionId,
      'globalAsyncOperationResourceTypeName':
          ?globalAsyncOperationResourceTypeName,
      'providerAuthentication':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderHubMetadataProviderAuthentication,
            Map<String, dynamic>
          >(providerAuthentication, (value) => value.toMap()),
      'providerAuthorizations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceProviderAuthorization>,
            List<Map<String, dynamic>>
          >(
            providerAuthorizations,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceProviderAuthorization,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'regionalAsyncOperationResourceTypeName':
          ?regionalAsyncOperationResourceTypeName,
      'thirdPartyProviderAuthorization':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderHubMetadataThirdPartyProviderAuthorization,
            Map<String, dynamic>
          >(thirdPartyProviderAuthorization, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      directRpRoleDefinitionId: pulumi.decodeOptionalInput(
        map['directRpRoleDefinitionId'],
        pulumi.decodeString,
      ),
      globalAsyncOperationResourceTypeName: pulumi.decodeOptionalInput(
        map['globalAsyncOperationResourceTypeName'],
        pulumi.decodeString,
      ),
      providerAuthentication: pulumi.decodeOptionalObjectInput(
        map['providerAuthentication'],
        ProviderHubMetadataProviderAuthentication.fromMap,
      ),
      providerAuthorizations: pulumi.decodeOptionalInput(
        map['providerAuthorizations'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceProviderAuthorization.fromMap,
        ),
      ),
      regionalAsyncOperationResourceTypeName: pulumi.decodeOptionalInput(
        map['regionalAsyncOperationResourceTypeName'],
        pulumi.decodeString,
      ),
      thirdPartyProviderAuthorization: pulumi.decodeOptionalObjectInput(
        map['thirdPartyProviderAuthorization'],
        ProviderHubMetadataThirdPartyProviderAuthorization.fromMap,
      ),
    );
  }
}
