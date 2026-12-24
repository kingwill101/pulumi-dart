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

/// Result data returned by getAccountConnection.
class const GetAccountConnectionResult({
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
  GetAccountConnectionResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetAccountConnectionResultPropertiesUnion.fromValue,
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
sealed class GetAccountConnectionResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetAccountConnectionResultPropertiesUnion item => item,
    AADAuthTypeConnectionPropertiesResponse item =>
      GetAccountConnectionResultPropertiesUnionAsAADAuthTypeConnectionPropertiesResponse(
        item,
      ),
    AccessKeyAuthTypeConnectionPropertiesResponse item =>
      GetAccountConnectionResultPropertiesUnionAsAccessKeyAuthTypeConnectionPropertiesResponse(
        item,
      ),
    AccountKeyAuthTypeConnectionPropertiesResponse item =>
      GetAccountConnectionResultPropertiesUnionAsAccountKeyAuthTypeConnectionPropertiesResponse(
        item,
      ),
    ApiKeyAuthConnectionPropertiesResponse item =>
      GetAccountConnectionResultPropertiesUnionAsApiKeyAuthConnectionPropertiesResponse(
        item,
      ),
    CustomKeysConnectionPropertiesResponse item =>
      GetAccountConnectionResultPropertiesUnionAsCustomKeysConnectionPropertiesResponse(
        item,
      ),
    ManagedIdentityAuthTypeConnectionPropertiesResponse item =>
      GetAccountConnectionResultPropertiesUnionAsManagedIdentityAuthTypeConnectionPropertiesResponse(
        item,
      ),
    NoneAuthTypeConnectionPropertiesResponse item =>
      GetAccountConnectionResultPropertiesUnionAsNoneAuthTypeConnectionPropertiesResponse(
        item,
      ),
    OAuth2AuthTypeConnectionPropertiesResponse item =>
      GetAccountConnectionResultPropertiesUnionAsOAuth2AuthTypeConnectionPropertiesResponse(
        item,
      ),
    PATAuthTypeConnectionPropertiesResponse item =>
      GetAccountConnectionResultPropertiesUnionAsPATAuthTypeConnectionPropertiesResponse(
        item,
      ),
    SASAuthTypeConnectionPropertiesResponse item =>
      GetAccountConnectionResultPropertiesUnionAsSASAuthTypeConnectionPropertiesResponse(
        item,
      ),
    ServicePrincipalAuthTypeConnectionPropertiesResponse item =>
      GetAccountConnectionResultPropertiesUnionAsServicePrincipalAuthTypeConnectionPropertiesResponse(
        item,
      ),
    UsernamePasswordAuthTypeConnectionPropertiesResponse item =>
      GetAccountConnectionResultPropertiesUnionAsUsernamePasswordAuthTypeConnectionPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetAccountConnectionResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetAccountConnectionResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['authType']) {
    'AAD' =>
      GetAccountConnectionResultPropertiesUnionAsAADAuthTypeConnectionPropertiesResponse(
        AADAuthTypeConnectionPropertiesResponse.fromMap(map),
      ),
    'AccessKey' =>
      GetAccountConnectionResultPropertiesUnionAsAccessKeyAuthTypeConnectionPropertiesResponse(
        AccessKeyAuthTypeConnectionPropertiesResponse.fromMap(map),
      ),
    'AccountKey' =>
      GetAccountConnectionResultPropertiesUnionAsAccountKeyAuthTypeConnectionPropertiesResponse(
        AccountKeyAuthTypeConnectionPropertiesResponse.fromMap(map),
      ),
    'ApiKey' =>
      GetAccountConnectionResultPropertiesUnionAsApiKeyAuthConnectionPropertiesResponse(
        ApiKeyAuthConnectionPropertiesResponse.fromMap(map),
      ),
    'CustomKeys' =>
      GetAccountConnectionResultPropertiesUnionAsCustomKeysConnectionPropertiesResponse(
        CustomKeysConnectionPropertiesResponse.fromMap(map),
      ),
    'ManagedIdentity' =>
      GetAccountConnectionResultPropertiesUnionAsManagedIdentityAuthTypeConnectionPropertiesResponse(
        ManagedIdentityAuthTypeConnectionPropertiesResponse.fromMap(map),
      ),
    'None' =>
      GetAccountConnectionResultPropertiesUnionAsNoneAuthTypeConnectionPropertiesResponse(
        NoneAuthTypeConnectionPropertiesResponse.fromMap(map),
      ),
    'OAuth2' =>
      GetAccountConnectionResultPropertiesUnionAsOAuth2AuthTypeConnectionPropertiesResponse(
        OAuth2AuthTypeConnectionPropertiesResponse.fromMap(map),
      ),
    'PAT' =>
      GetAccountConnectionResultPropertiesUnionAsPATAuthTypeConnectionPropertiesResponse(
        PATAuthTypeConnectionPropertiesResponse.fromMap(map),
      ),
    'SAS' =>
      GetAccountConnectionResultPropertiesUnionAsSASAuthTypeConnectionPropertiesResponse(
        SASAuthTypeConnectionPropertiesResponse.fromMap(map),
      ),
    'ServicePrincipal' =>
      GetAccountConnectionResultPropertiesUnionAsServicePrincipalAuthTypeConnectionPropertiesResponse(
        ServicePrincipalAuthTypeConnectionPropertiesResponse.fromMap(map),
      ),
    'UsernamePassword' =>
      GetAccountConnectionResultPropertiesUnionAsUsernamePasswordAuthTypeConnectionPropertiesResponse(
        UsernamePasswordAuthTypeConnectionPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetAccountConnectionResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetAccountConnectionResultPropertiesUnionAsAADAuthTypeConnectionPropertiesResponse(
  final AADAuthTypeConnectionPropertiesResponse value,
) extends GetAccountConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'AAD', ...value.toMap()};
}

final class const GetAccountConnectionResultPropertiesUnionAsAccessKeyAuthTypeConnectionPropertiesResponse(
  final AccessKeyAuthTypeConnectionPropertiesResponse value,
) extends GetAccountConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'AccessKey', ...value.toMap()};
}

final class const GetAccountConnectionResultPropertiesUnionAsAccountKeyAuthTypeConnectionPropertiesResponse(
  final AccountKeyAuthTypeConnectionPropertiesResponse value,
) extends GetAccountConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'AccountKey', ...value.toMap()};
}

final class const GetAccountConnectionResultPropertiesUnionAsApiKeyAuthConnectionPropertiesResponse(
  final ApiKeyAuthConnectionPropertiesResponse value,
) extends GetAccountConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'ApiKey', ...value.toMap()};
}

final class const GetAccountConnectionResultPropertiesUnionAsCustomKeysConnectionPropertiesResponse(
  final CustomKeysConnectionPropertiesResponse value,
) extends GetAccountConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'CustomKeys', ...value.toMap()};
}

final class const GetAccountConnectionResultPropertiesUnionAsManagedIdentityAuthTypeConnectionPropertiesResponse(
  final ManagedIdentityAuthTypeConnectionPropertiesResponse value,
) extends GetAccountConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'ManagedIdentity',
    ...value.toMap(),
  };
}

final class const GetAccountConnectionResultPropertiesUnionAsNoneAuthTypeConnectionPropertiesResponse(
  final NoneAuthTypeConnectionPropertiesResponse value,
) extends GetAccountConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'None', ...value.toMap()};
}

final class const GetAccountConnectionResultPropertiesUnionAsOAuth2AuthTypeConnectionPropertiesResponse(
  final OAuth2AuthTypeConnectionPropertiesResponse value,
) extends GetAccountConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'OAuth2', ...value.toMap()};
}

final class const GetAccountConnectionResultPropertiesUnionAsPATAuthTypeConnectionPropertiesResponse(
  final PATAuthTypeConnectionPropertiesResponse value,
) extends GetAccountConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'PAT', ...value.toMap()};
}

final class const GetAccountConnectionResultPropertiesUnionAsSASAuthTypeConnectionPropertiesResponse(
  final SASAuthTypeConnectionPropertiesResponse value,
) extends GetAccountConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'SAS', ...value.toMap()};
}

final class const GetAccountConnectionResultPropertiesUnionAsServicePrincipalAuthTypeConnectionPropertiesResponse(
  final ServicePrincipalAuthTypeConnectionPropertiesResponse value,
) extends GetAccountConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'ServicePrincipal',
    ...value.toMap(),
  };
}

final class const GetAccountConnectionResultPropertiesUnionAsUsernamePasswordAuthTypeConnectionPropertiesResponse(
  final UsernamePasswordAuthTypeConnectionPropertiesResponse value,
) extends GetAccountConnectionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'UsernamePassword',
    ...value.toMap(),
  };
}
