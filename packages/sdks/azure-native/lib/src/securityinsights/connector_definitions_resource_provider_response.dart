// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_provider_required_permissions_response.dart';

/// The resource provider details include the required permissions for the user to create connections.
/// The user should have the required permissions(Read\Write, ..) in the specified scope ProviderPermissionsScope against the specified resource provider.
class const ConnectorDefinitionsResourceProviderResponse({
  /// Gets or sets the permissions description text.
  required final pulumi.Input<String> permissionsDisplayText,

  /// Gets or sets the provider name.
  required final pulumi.Input<String> provider,

  /// Gets or sets the permissions provider display name.
  required final pulumi.Input<String> providerDisplayName,

  /// Required permissions for the connector resource provider that define in ResourceProviders.
  /// For more information about the permissions see &lt;see href="https://docs.microsoft.com/en-us/azure/role-based-access-control/role-definitions#actions-format"&gt;here&lt;/see&gt;.
  required final pulumi.Input<ResourceProviderRequiredPermissionsResponse>
  requiredPermissions,

  /// The scope on which the user should have permissions, in order to be able to create connections.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'permissionsDisplayText': permissionsDisplayText,
      'provider': provider,
      'providerDisplayName': providerDisplayName,
      'requiredPermissions':
          pulumi.Input.mapInputValue<
            ResourceProviderRequiredPermissionsResponse,
            Map<String, dynamic>
          >(requiredPermissions, (value) => value.toMap()),
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      permissionsDisplayText: pulumi.decodeInput(
        map['permissionsDisplayText'],
        pulumi.decodeString,
      ),
      provider: pulumi.decodeInput(map['provider'], pulumi.decodeString),
      providerDisplayName: pulumi.decodeInput(
        map['providerDisplayName'],
        pulumi.decodeString,
      ),
      requiredPermissions: pulumi.decodeObjectInput(
        map['requiredPermissions'],
        ResourceProviderRequiredPermissionsResponse.fromMap,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
