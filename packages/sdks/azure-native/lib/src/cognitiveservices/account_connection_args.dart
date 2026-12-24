import 'package:pulumi/pulumi.dart' as pulumi;

import 'aadauth_type_connection_properties.dart';
import 'access_key_auth_type_connection_properties.dart';
import 'account_key_auth_type_connection_properties.dart';
import 'api_key_auth_connection_properties.dart';
import 'custom_keys_connection_properties.dart';
import 'managed_identity_auth_type_connection_properties.dart';
import 'none_auth_type_connection_properties.dart';
import 'oauth2_auth_type_connection_properties.dart';
import 'patauth_type_connection_properties.dart';
import 'sasauth_type_connection_properties.dart';
import 'service_principal_auth_type_connection_properties.dart';
import 'username_password_auth_type_connection_properties.dart';

/// {@template pulumi_cognitiveservices_account_connection_args_doc}
/// The set of arguments for AccountConnection.
/// {@endtemplate}
/// {@macro pulumi_cognitiveservices_account_connection_args_doc}
class const AccountConnectionArgs({
  /// The name of Cognitive Services account.
  required final pulumi.Input<String> accountName,

  /// Friendly name of the connection
  final pulumi.Input<String?>? connectionName,

  /// Connection property base schema.
  required final pulumi.Input<dynamic> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  /// Typed view of [properties].
  pulumi.Output<AccountConnectionArgsPropertiesUnion> get propertiesValue =>
      pulumi.decodeUnionInput<AccountConnectionArgsPropertiesUnion>(
        properties,
        AccountConnectionArgsPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'connectionName': ?connectionName,
      'properties': properties,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      connectionName: pulumi.decodeOptionalInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'authType' wire property.
sealed class AccountConnectionArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AccountConnectionArgsPropertiesUnion item => item,
    AADAuthTypeConnectionProperties item =>
      AccountConnectionArgsPropertiesUnionAsAADAuthTypeConnectionProperties(
        item,
      ),
    AccessKeyAuthTypeConnectionProperties item =>
      AccountConnectionArgsPropertiesUnionAsAccessKeyAuthTypeConnectionProperties(
        item,
      ),
    AccountKeyAuthTypeConnectionProperties item =>
      AccountConnectionArgsPropertiesUnionAsAccountKeyAuthTypeConnectionProperties(
        item,
      ),
    ApiKeyAuthConnectionProperties item =>
      AccountConnectionArgsPropertiesUnionAsApiKeyAuthConnectionProperties(
        item,
      ),
    CustomKeysConnectionProperties item =>
      AccountConnectionArgsPropertiesUnionAsCustomKeysConnectionProperties(
        item,
      ),
    ManagedIdentityAuthTypeConnectionProperties item =>
      AccountConnectionArgsPropertiesUnionAsManagedIdentityAuthTypeConnectionProperties(
        item,
      ),
    NoneAuthTypeConnectionProperties item =>
      AccountConnectionArgsPropertiesUnionAsNoneAuthTypeConnectionProperties(
        item,
      ),
    OAuth2AuthTypeConnectionProperties item =>
      AccountConnectionArgsPropertiesUnionAsOAuth2AuthTypeConnectionProperties(
        item,
      ),
    PATAuthTypeConnectionProperties item =>
      AccountConnectionArgsPropertiesUnionAsPATAuthTypeConnectionProperties(
        item,
      ),
    SASAuthTypeConnectionProperties item =>
      AccountConnectionArgsPropertiesUnionAsSASAuthTypeConnectionProperties(
        item,
      ),
    ServicePrincipalAuthTypeConnectionProperties item =>
      AccountConnectionArgsPropertiesUnionAsServicePrincipalAuthTypeConnectionProperties(
        item,
      ),
    UsernamePasswordAuthTypeConnectionProperties item =>
      AccountConnectionArgsPropertiesUnionAsUsernamePasswordAuthTypeConnectionProperties(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AccountConnectionArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AccountConnectionArgsPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['authType']) {
    'AAD' =>
      AccountConnectionArgsPropertiesUnionAsAADAuthTypeConnectionProperties(
        AADAuthTypeConnectionProperties.fromMap(map),
      ),
    'AccessKey' =>
      AccountConnectionArgsPropertiesUnionAsAccessKeyAuthTypeConnectionProperties(
        AccessKeyAuthTypeConnectionProperties.fromMap(map),
      ),
    'AccountKey' =>
      AccountConnectionArgsPropertiesUnionAsAccountKeyAuthTypeConnectionProperties(
        AccountKeyAuthTypeConnectionProperties.fromMap(map),
      ),
    'ApiKey' =>
      AccountConnectionArgsPropertiesUnionAsApiKeyAuthConnectionProperties(
        ApiKeyAuthConnectionProperties.fromMap(map),
      ),
    'CustomKeys' =>
      AccountConnectionArgsPropertiesUnionAsCustomKeysConnectionProperties(
        CustomKeysConnectionProperties.fromMap(map),
      ),
    'ManagedIdentity' =>
      AccountConnectionArgsPropertiesUnionAsManagedIdentityAuthTypeConnectionProperties(
        ManagedIdentityAuthTypeConnectionProperties.fromMap(map),
      ),
    'None' =>
      AccountConnectionArgsPropertiesUnionAsNoneAuthTypeConnectionProperties(
        NoneAuthTypeConnectionProperties.fromMap(map),
      ),
    'OAuth2' =>
      AccountConnectionArgsPropertiesUnionAsOAuth2AuthTypeConnectionProperties(
        OAuth2AuthTypeConnectionProperties.fromMap(map),
      ),
    'PAT' =>
      AccountConnectionArgsPropertiesUnionAsPATAuthTypeConnectionProperties(
        PATAuthTypeConnectionProperties.fromMap(map),
      ),
    'SAS' =>
      AccountConnectionArgsPropertiesUnionAsSASAuthTypeConnectionProperties(
        SASAuthTypeConnectionProperties.fromMap(map),
      ),
    'ServicePrincipal' =>
      AccountConnectionArgsPropertiesUnionAsServicePrincipalAuthTypeConnectionProperties(
        ServicePrincipalAuthTypeConnectionProperties.fromMap(map),
      ),
    'UsernamePassword' =>
      AccountConnectionArgsPropertiesUnionAsUsernamePasswordAuthTypeConnectionProperties(
        UsernamePasswordAuthTypeConnectionProperties.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AccountConnectionArgsPropertiesUnion discriminator',
    ),
  };
}

final class const AccountConnectionArgsPropertiesUnionAsAADAuthTypeConnectionProperties(
  final AADAuthTypeConnectionProperties value,
) extends AccountConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'AAD', ...value.toMap()};
}

final class const AccountConnectionArgsPropertiesUnionAsAccessKeyAuthTypeConnectionProperties(
  final AccessKeyAuthTypeConnectionProperties value,
) extends AccountConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'AccessKey', ...value.toMap()};
}

final class const AccountConnectionArgsPropertiesUnionAsAccountKeyAuthTypeConnectionProperties(
  final AccountKeyAuthTypeConnectionProperties value,
) extends AccountConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'AccountKey', ...value.toMap()};
}

final class const AccountConnectionArgsPropertiesUnionAsApiKeyAuthConnectionProperties(
  final ApiKeyAuthConnectionProperties value,
) extends AccountConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'ApiKey', ...value.toMap()};
}

final class const AccountConnectionArgsPropertiesUnionAsCustomKeysConnectionProperties(
  final CustomKeysConnectionProperties value,
) extends AccountConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'CustomKeys', ...value.toMap()};
}

final class const AccountConnectionArgsPropertiesUnionAsManagedIdentityAuthTypeConnectionProperties(
  final ManagedIdentityAuthTypeConnectionProperties value,
) extends AccountConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'ManagedIdentity',
    ...value.toMap(),
  };
}

final class const AccountConnectionArgsPropertiesUnionAsNoneAuthTypeConnectionProperties(
  final NoneAuthTypeConnectionProperties value,
) extends AccountConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'None', ...value.toMap()};
}

final class const AccountConnectionArgsPropertiesUnionAsOAuth2AuthTypeConnectionProperties(
  final OAuth2AuthTypeConnectionProperties value,
) extends AccountConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'OAuth2', ...value.toMap()};
}

final class const AccountConnectionArgsPropertiesUnionAsPATAuthTypeConnectionProperties(
  final PATAuthTypeConnectionProperties value,
) extends AccountConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'PAT', ...value.toMap()};
}

final class const AccountConnectionArgsPropertiesUnionAsSASAuthTypeConnectionProperties(
  final SASAuthTypeConnectionProperties value,
) extends AccountConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'SAS', ...value.toMap()};
}

final class const AccountConnectionArgsPropertiesUnionAsServicePrincipalAuthTypeConnectionProperties(
  final ServicePrincipalAuthTypeConnectionProperties value,
) extends AccountConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'ServicePrincipal',
    ...value.toMap(),
  };
}

final class const AccountConnectionArgsPropertiesUnionAsUsernamePasswordAuthTypeConnectionProperties(
  final UsernamePasswordAuthTypeConnectionProperties value,
) extends AccountConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'UsernamePassword',
    ...value.toMap(),
  };
}
