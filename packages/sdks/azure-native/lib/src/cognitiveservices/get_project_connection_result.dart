import 'package:pulumi/pulumi.dart' as pulumi;

import 'aadauth_type_connection_properties_response.dart';
import 'access_key_auth_type_connection_properties_response.dart';
import 'account_key_auth_type_connection_properties_response.dart';
import 'api_key_auth_connection_properties_response.dart';
import 'custom_keys_connection_properties_response.dart';
import 'managed_identity_auth_type_connection_properties_response.dart';
import 'none_auth_type_connection_properties_response.dart';
import 'oauth2_auth_type_connection_properties_response.dart';
import 'patauth_type_connection_properties_response.dart';
import 'sasauth_type_connection_properties_response.dart';
import 'service_principal_auth_type_connection_properties_response.dart';
import 'username_password_auth_type_connection_properties_response.dart';

/// Result data returned by getProjectConnection.
class const GetProjectConnectionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// Connection property base schema.
  final dynamic properties,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [properties].
  GetProjectConnectionResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetProjectConnectionResultPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'properties': ?properties,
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
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'authType' wire property.
sealed class GetProjectConnectionResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetProjectConnectionResultPropertiesUnion item => item,
    AADAuthTypeConnectionPropertiesResponse item =>
      GetProjectConnectionResultPropertiesUnionAsAADAuthTypeConnectionPropertiesResponse(
        item,
      ),
    AccessKeyAuthTypeConnectionPropertiesResponse item =>
      GetProjectConnectionResultPropertiesUnionAsAccessKeyAuthTypeConnectionPropertiesResponse(
        item,
      ),
    AccountKeyAuthTypeConnectionPropertiesResponse item =>
      GetProjectConnectionResultPropertiesUnionAsAccountKeyAuthTypeConnectionPropertiesResponse(
        item,
      ),
    ApiKeyAuthConnectionPropertiesResponse item =>
      GetProjectConnectionResultPropertiesUnionAsApiKeyAuthConnectionPropertiesResponse(
        item,
      ),
    CustomKeysConnectionPropertiesResponse item =>
      GetProjectConnectionResultPropertiesUnionAsCustomKeysConnectionPropertiesResponse(
        item,
      ),
    ManagedIdentityAuthTypeConnectionPropertiesResponse item =>
      GetProjectConnectionResultPropertiesUnionAsManagedIdentityAuthTypeConnectionPropertiesResponse(
        item,
      ),
    NoneAuthTypeConnectionPropertiesResponse item =>
      GetProjectConnectionResultPropertiesUnionAsNoneAuthTypeConnectionPropertiesResponse(
        item,
      ),
    OAuth2AuthTypeConnectionPropertiesResponse item =>
      GetProjectConnectionResultPropertiesUnionAsOAuth2AuthTypeConnectionPropertiesResponse(
        item,
      ),
    PATAuthTypeConnectionPropertiesResponse item =>
      GetProjectConnectionResultPropertiesUnionAsPATAuthTypeConnectionPropertiesResponse(
        item,
      ),
    SASAuthTypeConnectionPropertiesResponse item =>
      GetProjectConnectionResultPropertiesUnionAsSASAuthTypeConnectionPropertiesResponse(
        item,
      ),
    ServicePrincipalAuthTypeConnectionPropertiesResponse item =>
      GetProjectConnectionResultPropertiesUnionAsServicePrincipalAuthTypeConnectionPropertiesResponse(
        item,
      ),
    UsernamePasswordAuthTypeConnectionPropertiesResponse item =>
      GetProjectConnectionResultPropertiesUnionAsUsernamePasswordAuthTypeConnectionPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetProjectConnectionResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetProjectConnectionResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['authType']) {
    'AAD' =>
      GetProjectConnectionResultPropertiesUnionAsAADAuthTypeConnectionPropertiesResponse(
        AADAuthTypeConnectionPropertiesResponse.fromMap(map),
      ),
    'AccessKey' =>
      GetProjectConnectionResultPropertiesUnionAsAccessKeyAuthTypeConnectionPropertiesResponse(
        AccessKeyAuthTypeConnectionPropertiesResponse.fromMap(map),
      ),
    'AccountKey' =>
      GetProjectConnectionResultPropertiesUnionAsAccountKeyAuthTypeConnectionPropertiesResponse(
        AccountKeyAuthTypeConnectionPropertiesResponse.fromMap(map),
      ),
    'ApiKey' =>
      GetProjectConnectionResultPropertiesUnionAsApiKeyAuthConnectionPropertiesResponse(
        ApiKeyAuthConnectionPropertiesResponse.fromMap(map),
      ),
    'CustomKeys' =>
      GetProjectConnectionResultPropertiesUnionAsCustomKeysConnectionPropertiesResponse(
        CustomKeysConnectionPropertiesResponse.fromMap(map),
      ),
    'ManagedIdentity' =>
      GetProjectConnectionResultPropertiesUnionAsManagedIdentityAuthTypeConnectionPropertiesResponse(
        ManagedIdentityAuthTypeConnectionPropertiesResponse.fromMap(map),
      ),
    'None' =>
      GetProjectConnectionResultPropertiesUnionAsNoneAuthTypeConnectionPropertiesResponse(
        NoneAuthTypeConnectionPropertiesResponse.fromMap(map),
      ),
    'OAuth2' =>
      GetProjectConnectionResultPropertiesUnionAsOAuth2AuthTypeConnectionPropertiesResponse(
        OAuth2AuthTypeConnectionPropertiesResponse.fromMap(map),
      ),
    'PAT' =>
      GetProjectConnectionResultPropertiesUnionAsPATAuthTypeConnectionPropertiesResponse(
        PATAuthTypeConnectionPropertiesResponse.fromMap(map),
      ),
    'SAS' =>
      GetProjectConnectionResultPropertiesUnionAsSASAuthTypeConnectionPropertiesResponse(
        SASAuthTypeConnectionPropertiesResponse.fromMap(map),
      ),
    'ServicePrincipal' =>
      GetProjectConnectionResultPropertiesUnionAsServicePrincipalAuthTypeConnectionPropertiesResponse(
        ServicePrincipalAuthTypeConnectionPropertiesResponse.fromMap(map),
      ),
    'UsernamePassword' =>
      GetProjectConnectionResultPropertiesUnionAsUsernamePasswordAuthTypeConnectionPropertiesResponse(
        UsernamePasswordAuthTypeConnectionPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetProjectConnectionResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetProjectConnectionResultPropertiesUnionAsAADAuthTypeConnectionPropertiesResponse(
  final AADAuthTypeConnectionPropertiesResponse value,
) extends GetProjectConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'AAD', ...value.toMap()};
}

final class const GetProjectConnectionResultPropertiesUnionAsAccessKeyAuthTypeConnectionPropertiesResponse(
  final AccessKeyAuthTypeConnectionPropertiesResponse value,
) extends GetProjectConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'AccessKey', ...value.toMap()};
}

final class const GetProjectConnectionResultPropertiesUnionAsAccountKeyAuthTypeConnectionPropertiesResponse(
  final AccountKeyAuthTypeConnectionPropertiesResponse value,
) extends GetProjectConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'AccountKey', ...value.toMap()};
}

final class const GetProjectConnectionResultPropertiesUnionAsApiKeyAuthConnectionPropertiesResponse(
  final ApiKeyAuthConnectionPropertiesResponse value,
) extends GetProjectConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'ApiKey', ...value.toMap()};
}

final class const GetProjectConnectionResultPropertiesUnionAsCustomKeysConnectionPropertiesResponse(
  final CustomKeysConnectionPropertiesResponse value,
) extends GetProjectConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'CustomKeys', ...value.toMap()};
}

final class const GetProjectConnectionResultPropertiesUnionAsManagedIdentityAuthTypeConnectionPropertiesResponse(
  final ManagedIdentityAuthTypeConnectionPropertiesResponse value,
) extends GetProjectConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'ManagedIdentity',
    ...value.toMap(),
  };
}

final class const GetProjectConnectionResultPropertiesUnionAsNoneAuthTypeConnectionPropertiesResponse(
  final NoneAuthTypeConnectionPropertiesResponse value,
) extends GetProjectConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'None', ...value.toMap()};
}

final class const GetProjectConnectionResultPropertiesUnionAsOAuth2AuthTypeConnectionPropertiesResponse(
  final OAuth2AuthTypeConnectionPropertiesResponse value,
) extends GetProjectConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'OAuth2', ...value.toMap()};
}

final class const GetProjectConnectionResultPropertiesUnionAsPATAuthTypeConnectionPropertiesResponse(
  final PATAuthTypeConnectionPropertiesResponse value,
) extends GetProjectConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'PAT', ...value.toMap()};
}

final class const GetProjectConnectionResultPropertiesUnionAsSASAuthTypeConnectionPropertiesResponse(
  final SASAuthTypeConnectionPropertiesResponse value,
) extends GetProjectConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'SAS', ...value.toMap()};
}

final class const GetProjectConnectionResultPropertiesUnionAsServicePrincipalAuthTypeConnectionPropertiesResponse(
  final ServicePrincipalAuthTypeConnectionPropertiesResponse value,
) extends GetProjectConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'ServicePrincipal',
    ...value.toMap(),
  };
}

final class const GetProjectConnectionResultPropertiesUnionAsUsernamePasswordAuthTypeConnectionPropertiesResponse(
  final UsernamePasswordAuthTypeConnectionPropertiesResponse value,
) extends GetProjectConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'UsernamePassword',
    ...value.toMap(),
  };
}
