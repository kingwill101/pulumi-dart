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

/// Result data returned by getWorkspaceConnection.
class const GetWorkspaceConnectionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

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
  /// Typed view of [properties].
  GetWorkspaceConnectionResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetWorkspaceConnectionResultPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'properties': ?properties,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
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
sealed class GetWorkspaceConnectionResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetWorkspaceConnectionResultPropertiesUnion item => item,
    AADAuthTypeWorkspaceConnectionPropertiesResponse item =>
      GetWorkspaceConnectionResultPropertiesUnionAsAADAuthTypeWorkspaceConnectionPropertiesResponse(
        item,
      ),
    AccessKeyAuthTypeWorkspaceConnectionPropertiesResponse item =>
      GetWorkspaceConnectionResultPropertiesUnionAsAccessKeyAuthTypeWorkspaceConnectionPropertiesResponse(
        item,
      ),
    AccountKeyAuthTypeWorkspaceConnectionPropertiesResponse item =>
      GetWorkspaceConnectionResultPropertiesUnionAsAccountKeyAuthTypeWorkspaceConnectionPropertiesResponse(
        item,
      ),
    ApiKeyAuthWorkspaceConnectionPropertiesResponse item =>
      GetWorkspaceConnectionResultPropertiesUnionAsApiKeyAuthWorkspaceConnectionPropertiesResponse(
        item,
      ),
    CustomKeysWorkspaceConnectionPropertiesResponse item =>
      GetWorkspaceConnectionResultPropertiesUnionAsCustomKeysWorkspaceConnectionPropertiesResponse(
        item,
      ),
    ManagedIdentityAuthTypeWorkspaceConnectionPropertiesResponse item =>
      GetWorkspaceConnectionResultPropertiesUnionAsManagedIdentityAuthTypeWorkspaceConnectionPropertiesResponse(
        item,
      ),
    NoneAuthTypeWorkspaceConnectionPropertiesResponse item =>
      GetWorkspaceConnectionResultPropertiesUnionAsNoneAuthTypeWorkspaceConnectionPropertiesResponse(
        item,
      ),
    OAuth2AuthTypeWorkspaceConnectionPropertiesResponse item =>
      GetWorkspaceConnectionResultPropertiesUnionAsOAuth2AuthTypeWorkspaceConnectionPropertiesResponse(
        item,
      ),
    PATAuthTypeWorkspaceConnectionPropertiesResponse item =>
      GetWorkspaceConnectionResultPropertiesUnionAsPATAuthTypeWorkspaceConnectionPropertiesResponse(
        item,
      ),
    SASAuthTypeWorkspaceConnectionPropertiesResponse item =>
      GetWorkspaceConnectionResultPropertiesUnionAsSASAuthTypeWorkspaceConnectionPropertiesResponse(
        item,
      ),
    ServicePrincipalAuthTypeWorkspaceConnectionPropertiesResponse item =>
      GetWorkspaceConnectionResultPropertiesUnionAsServicePrincipalAuthTypeWorkspaceConnectionPropertiesResponse(
        item,
      ),
    UsernamePasswordAuthTypeWorkspaceConnectionPropertiesResponse item =>
      GetWorkspaceConnectionResultPropertiesUnionAsUsernamePasswordAuthTypeWorkspaceConnectionPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetWorkspaceConnectionResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetWorkspaceConnectionResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['authType']) {
    'AAD' =>
      GetWorkspaceConnectionResultPropertiesUnionAsAADAuthTypeWorkspaceConnectionPropertiesResponse(
        AADAuthTypeWorkspaceConnectionPropertiesResponse.fromMap(map),
      ),
    'AccessKey' =>
      GetWorkspaceConnectionResultPropertiesUnionAsAccessKeyAuthTypeWorkspaceConnectionPropertiesResponse(
        AccessKeyAuthTypeWorkspaceConnectionPropertiesResponse.fromMap(map),
      ),
    'AccountKey' =>
      GetWorkspaceConnectionResultPropertiesUnionAsAccountKeyAuthTypeWorkspaceConnectionPropertiesResponse(
        AccountKeyAuthTypeWorkspaceConnectionPropertiesResponse.fromMap(map),
      ),
    'ApiKey' =>
      GetWorkspaceConnectionResultPropertiesUnionAsApiKeyAuthWorkspaceConnectionPropertiesResponse(
        ApiKeyAuthWorkspaceConnectionPropertiesResponse.fromMap(map),
      ),
    'CustomKeys' =>
      GetWorkspaceConnectionResultPropertiesUnionAsCustomKeysWorkspaceConnectionPropertiesResponse(
        CustomKeysWorkspaceConnectionPropertiesResponse.fromMap(map),
      ),
    'ManagedIdentity' =>
      GetWorkspaceConnectionResultPropertiesUnionAsManagedIdentityAuthTypeWorkspaceConnectionPropertiesResponse(
        ManagedIdentityAuthTypeWorkspaceConnectionPropertiesResponse.fromMap(
          map,
        ),
      ),
    'None' =>
      GetWorkspaceConnectionResultPropertiesUnionAsNoneAuthTypeWorkspaceConnectionPropertiesResponse(
        NoneAuthTypeWorkspaceConnectionPropertiesResponse.fromMap(map),
      ),
    'OAuth2' =>
      GetWorkspaceConnectionResultPropertiesUnionAsOAuth2AuthTypeWorkspaceConnectionPropertiesResponse(
        OAuth2AuthTypeWorkspaceConnectionPropertiesResponse.fromMap(map),
      ),
    'PAT' =>
      GetWorkspaceConnectionResultPropertiesUnionAsPATAuthTypeWorkspaceConnectionPropertiesResponse(
        PATAuthTypeWorkspaceConnectionPropertiesResponse.fromMap(map),
      ),
    'SAS' =>
      GetWorkspaceConnectionResultPropertiesUnionAsSASAuthTypeWorkspaceConnectionPropertiesResponse(
        SASAuthTypeWorkspaceConnectionPropertiesResponse.fromMap(map),
      ),
    'ServicePrincipal' =>
      GetWorkspaceConnectionResultPropertiesUnionAsServicePrincipalAuthTypeWorkspaceConnectionPropertiesResponse(
        ServicePrincipalAuthTypeWorkspaceConnectionPropertiesResponse.fromMap(
          map,
        ),
      ),
    'UsernamePassword' =>
      GetWorkspaceConnectionResultPropertiesUnionAsUsernamePasswordAuthTypeWorkspaceConnectionPropertiesResponse(
        UsernamePasswordAuthTypeWorkspaceConnectionPropertiesResponse.fromMap(
          map,
        ),
      ),
    _ => throw FormatException(
      'Unknown GetWorkspaceConnectionResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetWorkspaceConnectionResultPropertiesUnionAsAADAuthTypeWorkspaceConnectionPropertiesResponse(
  final AADAuthTypeWorkspaceConnectionPropertiesResponse value,
) extends GetWorkspaceConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'AAD', ...value.toMap()};
}

final class const GetWorkspaceConnectionResultPropertiesUnionAsAccessKeyAuthTypeWorkspaceConnectionPropertiesResponse(
  final AccessKeyAuthTypeWorkspaceConnectionPropertiesResponse value,
) extends GetWorkspaceConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'AccessKey', ...value.toMap()};
}

final class const GetWorkspaceConnectionResultPropertiesUnionAsAccountKeyAuthTypeWorkspaceConnectionPropertiesResponse(
  final AccountKeyAuthTypeWorkspaceConnectionPropertiesResponse value,
) extends GetWorkspaceConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'AccountKey', ...value.toMap()};
}

final class const GetWorkspaceConnectionResultPropertiesUnionAsApiKeyAuthWorkspaceConnectionPropertiesResponse(
  final ApiKeyAuthWorkspaceConnectionPropertiesResponse value,
) extends GetWorkspaceConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'ApiKey', ...value.toMap()};
}

final class const GetWorkspaceConnectionResultPropertiesUnionAsCustomKeysWorkspaceConnectionPropertiesResponse(
  final CustomKeysWorkspaceConnectionPropertiesResponse value,
) extends GetWorkspaceConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'CustomKeys', ...value.toMap()};
}

final class const GetWorkspaceConnectionResultPropertiesUnionAsManagedIdentityAuthTypeWorkspaceConnectionPropertiesResponse(
  final ManagedIdentityAuthTypeWorkspaceConnectionPropertiesResponse value,
) extends GetWorkspaceConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'ManagedIdentity',
    ...value.toMap(),
  };
}

final class const GetWorkspaceConnectionResultPropertiesUnionAsNoneAuthTypeWorkspaceConnectionPropertiesResponse(
  final NoneAuthTypeWorkspaceConnectionPropertiesResponse value,
) extends GetWorkspaceConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'None', ...value.toMap()};
}

final class const GetWorkspaceConnectionResultPropertiesUnionAsOAuth2AuthTypeWorkspaceConnectionPropertiesResponse(
  final OAuth2AuthTypeWorkspaceConnectionPropertiesResponse value,
) extends GetWorkspaceConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'OAuth2', ...value.toMap()};
}

final class const GetWorkspaceConnectionResultPropertiesUnionAsPATAuthTypeWorkspaceConnectionPropertiesResponse(
  final PATAuthTypeWorkspaceConnectionPropertiesResponse value,
) extends GetWorkspaceConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'PAT', ...value.toMap()};
}

final class const GetWorkspaceConnectionResultPropertiesUnionAsSASAuthTypeWorkspaceConnectionPropertiesResponse(
  final SASAuthTypeWorkspaceConnectionPropertiesResponse value,
) extends GetWorkspaceConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'SAS', ...value.toMap()};
}

final class const GetWorkspaceConnectionResultPropertiesUnionAsServicePrincipalAuthTypeWorkspaceConnectionPropertiesResponse(
  final ServicePrincipalAuthTypeWorkspaceConnectionPropertiesResponse value,
) extends GetWorkspaceConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'ServicePrincipal',
    ...value.toMap(),
  };
}

final class const GetWorkspaceConnectionResultPropertiesUnionAsUsernamePasswordAuthTypeWorkspaceConnectionPropertiesResponse(
  final UsernamePasswordAuthTypeWorkspaceConnectionPropertiesResponse value,
) extends GetWorkspaceConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'UsernamePassword',
    ...value.toMap(),
  };
}
