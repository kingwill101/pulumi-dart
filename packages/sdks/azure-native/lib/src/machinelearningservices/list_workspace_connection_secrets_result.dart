import 'package:pulumi/pulumi.dart' as pulumi;

import 'aadauth_type_workspace_connection_properties_response.dart';
import 'access_key_auth_type_workspace_connection_properties_response.dart';
import 'account_key_auth_type_workspace_connection_properties_response.dart';
import 'api_key_auth_workspace_connection_properties_response.dart';
import 'custom_keys_workspace_connection_properties_response.dart';
import 'managed_identity_auth_type_workspace_connection_properties_response.dart';
import 'none_auth_type_workspace_connection_properties_response.dart';
import 'oauth2_auth_type_workspace_connection_properties_response.dart';
import 'patauth_type_workspace_connection_properties_response.dart';
import 'sasauth_type_workspace_connection_properties_response.dart';
import 'service_principal_auth_type_workspace_connection_properties_response.dart';
import 'system_data_response.dart';
import 'username_password_auth_type_workspace_connection_properties_response.dart';

/// Result data returned by listWorkspaceConnectionSecrets.
class const ListWorkspaceConnectionSecretsResult({
  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,
  final dynamic properties,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'properties': ?properties,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'authType' wire property.
sealed class ListWorkspaceConnectionSecretsResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromMap(Map<String, dynamic> map) => switch (map['authType']) {
    'AAD' =>
      ListWorkspaceConnectionSecretsResultPropertiesUnionAsAADAuthTypeWorkspaceConnectionPropertiesResponse(
        AADAuthTypeWorkspaceConnectionPropertiesResponse.fromMap(map),
      ),
    'AccessKey' =>
      ListWorkspaceConnectionSecretsResultPropertiesUnionAsAccessKeyAuthTypeWorkspaceConnectionPropertiesResponse(
        AccessKeyAuthTypeWorkspaceConnectionPropertiesResponse.fromMap(map),
      ),
    'AccountKey' =>
      ListWorkspaceConnectionSecretsResultPropertiesUnionAsAccountKeyAuthTypeWorkspaceConnectionPropertiesResponse(
        AccountKeyAuthTypeWorkspaceConnectionPropertiesResponse.fromMap(map),
      ),
    'ApiKey' =>
      ListWorkspaceConnectionSecretsResultPropertiesUnionAsApiKeyAuthWorkspaceConnectionPropertiesResponse(
        ApiKeyAuthWorkspaceConnectionPropertiesResponse.fromMap(map),
      ),
    'CustomKeys' =>
      ListWorkspaceConnectionSecretsResultPropertiesUnionAsCustomKeysWorkspaceConnectionPropertiesResponse(
        CustomKeysWorkspaceConnectionPropertiesResponse.fromMap(map),
      ),
    'ManagedIdentity' =>
      ListWorkspaceConnectionSecretsResultPropertiesUnionAsManagedIdentityAuthTypeWorkspaceConnectionPropertiesResponse(
        ManagedIdentityAuthTypeWorkspaceConnectionPropertiesResponse.fromMap(
          map,
        ),
      ),
    'None' =>
      ListWorkspaceConnectionSecretsResultPropertiesUnionAsNoneAuthTypeWorkspaceConnectionPropertiesResponse(
        NoneAuthTypeWorkspaceConnectionPropertiesResponse.fromMap(map),
      ),
    'OAuth2' =>
      ListWorkspaceConnectionSecretsResultPropertiesUnionAsOAuth2AuthTypeWorkspaceConnectionPropertiesResponse(
        OAuth2AuthTypeWorkspaceConnectionPropertiesResponse.fromMap(map),
      ),
    'PAT' =>
      ListWorkspaceConnectionSecretsResultPropertiesUnionAsPATAuthTypeWorkspaceConnectionPropertiesResponse(
        PATAuthTypeWorkspaceConnectionPropertiesResponse.fromMap(map),
      ),
    'SAS' =>
      ListWorkspaceConnectionSecretsResultPropertiesUnionAsSASAuthTypeWorkspaceConnectionPropertiesResponse(
        SASAuthTypeWorkspaceConnectionPropertiesResponse.fromMap(map),
      ),
    'ServicePrincipal' =>
      ListWorkspaceConnectionSecretsResultPropertiesUnionAsServicePrincipalAuthTypeWorkspaceConnectionPropertiesResponse(
        ServicePrincipalAuthTypeWorkspaceConnectionPropertiesResponse.fromMap(
          map,
        ),
      ),
    'UsernamePassword' =>
      ListWorkspaceConnectionSecretsResultPropertiesUnionAsUsernamePasswordAuthTypeWorkspaceConnectionPropertiesResponse(
        UsernamePasswordAuthTypeWorkspaceConnectionPropertiesResponse.fromMap(
          map,
        ),
      ),
    _ => throw FormatException(
      'Unknown ListWorkspaceConnectionSecretsResultPropertiesUnion discriminator',
    ),
  };
}

final class const ListWorkspaceConnectionSecretsResultPropertiesUnionAsAADAuthTypeWorkspaceConnectionPropertiesResponse(
  final AADAuthTypeWorkspaceConnectionPropertiesResponse value,
) extends ListWorkspaceConnectionSecretsResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'AAD', ...value.toMap()};
}

final class const ListWorkspaceConnectionSecretsResultPropertiesUnionAsAccessKeyAuthTypeWorkspaceConnectionPropertiesResponse(
  final AccessKeyAuthTypeWorkspaceConnectionPropertiesResponse value,
) extends ListWorkspaceConnectionSecretsResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'AccessKey', ...value.toMap()};
}

final class const ListWorkspaceConnectionSecretsResultPropertiesUnionAsAccountKeyAuthTypeWorkspaceConnectionPropertiesResponse(
  final AccountKeyAuthTypeWorkspaceConnectionPropertiesResponse value,
) extends ListWorkspaceConnectionSecretsResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'AccountKey', ...value.toMap()};
}

final class const ListWorkspaceConnectionSecretsResultPropertiesUnionAsApiKeyAuthWorkspaceConnectionPropertiesResponse(
  final ApiKeyAuthWorkspaceConnectionPropertiesResponse value,
) extends ListWorkspaceConnectionSecretsResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'ApiKey', ...value.toMap()};
}

final class const ListWorkspaceConnectionSecretsResultPropertiesUnionAsCustomKeysWorkspaceConnectionPropertiesResponse(
  final CustomKeysWorkspaceConnectionPropertiesResponse value,
) extends ListWorkspaceConnectionSecretsResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'CustomKeys', ...value.toMap()};
}

final class const ListWorkspaceConnectionSecretsResultPropertiesUnionAsManagedIdentityAuthTypeWorkspaceConnectionPropertiesResponse(
  final ManagedIdentityAuthTypeWorkspaceConnectionPropertiesResponse value,
) extends ListWorkspaceConnectionSecretsResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'ManagedIdentity',
    ...value.toMap(),
  };
}

final class const ListWorkspaceConnectionSecretsResultPropertiesUnionAsNoneAuthTypeWorkspaceConnectionPropertiesResponse(
  final NoneAuthTypeWorkspaceConnectionPropertiesResponse value,
) extends ListWorkspaceConnectionSecretsResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'None', ...value.toMap()};
}

final class const ListWorkspaceConnectionSecretsResultPropertiesUnionAsOAuth2AuthTypeWorkspaceConnectionPropertiesResponse(
  final OAuth2AuthTypeWorkspaceConnectionPropertiesResponse value,
) extends ListWorkspaceConnectionSecretsResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'OAuth2', ...value.toMap()};
}

final class const ListWorkspaceConnectionSecretsResultPropertiesUnionAsPATAuthTypeWorkspaceConnectionPropertiesResponse(
  final PATAuthTypeWorkspaceConnectionPropertiesResponse value,
) extends ListWorkspaceConnectionSecretsResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'PAT', ...value.toMap()};
}

final class const ListWorkspaceConnectionSecretsResultPropertiesUnionAsSASAuthTypeWorkspaceConnectionPropertiesResponse(
  final SASAuthTypeWorkspaceConnectionPropertiesResponse value,
) extends ListWorkspaceConnectionSecretsResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'SAS', ...value.toMap()};
}

final class const ListWorkspaceConnectionSecretsResultPropertiesUnionAsServicePrincipalAuthTypeWorkspaceConnectionPropertiesResponse(
  final ServicePrincipalAuthTypeWorkspaceConnectionPropertiesResponse value,
) extends ListWorkspaceConnectionSecretsResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'ServicePrincipal',
    ...value.toMap(),
  };
}

final class const ListWorkspaceConnectionSecretsResultPropertiesUnionAsUsernamePasswordAuthTypeWorkspaceConnectionPropertiesResponse(
  final UsernamePasswordAuthTypeWorkspaceConnectionPropertiesResponse value,
) extends ListWorkspaceConnectionSecretsResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'UsernamePassword',
    ...value.toMap(),
  };
}
