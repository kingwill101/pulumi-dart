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

/// {@template pulumi_cognitiveservices_project_connection_args_doc}
/// The set of arguments for ProjectConnection.
/// {@endtemplate}
/// {@macro pulumi_cognitiveservices_project_connection_args_doc}
class const ProjectConnectionArgs({
  /// The name of Cognitive Services account.
  required final pulumi.Input<String> accountName,

  /// Friendly name of the connection
  final pulumi.Input<String?>? connectionName,

  /// The name of Cognitive Services account's project.
  required final pulumi.Input<String> projectName,

  /// Connection property base schema.
  required final pulumi.Input<dynamic> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  /// Typed view of [properties].
  pulumi.Output<ProjectConnectionArgsPropertiesUnion> get propertiesValue =>
      pulumi.decodeUnionInput<ProjectConnectionArgsPropertiesUnion>(
        properties,
        ProjectConnectionArgsPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'connectionName': ?connectionName,
      'projectName': projectName,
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
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'authType' wire property.
sealed class ProjectConnectionArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ProjectConnectionArgsPropertiesUnion item => item,
    AADAuthTypeConnectionProperties item =>
      ProjectConnectionArgsPropertiesUnionAsAADAuthTypeConnectionProperties(
        item,
      ),
    AccessKeyAuthTypeConnectionProperties item =>
      ProjectConnectionArgsPropertiesUnionAsAccessKeyAuthTypeConnectionProperties(
        item,
      ),
    AccountKeyAuthTypeConnectionProperties item =>
      ProjectConnectionArgsPropertiesUnionAsAccountKeyAuthTypeConnectionProperties(
        item,
      ),
    ApiKeyAuthConnectionProperties item =>
      ProjectConnectionArgsPropertiesUnionAsApiKeyAuthConnectionProperties(
        item,
      ),
    CustomKeysConnectionProperties item =>
      ProjectConnectionArgsPropertiesUnionAsCustomKeysConnectionProperties(
        item,
      ),
    ManagedIdentityAuthTypeConnectionProperties item =>
      ProjectConnectionArgsPropertiesUnionAsManagedIdentityAuthTypeConnectionProperties(
        item,
      ),
    NoneAuthTypeConnectionProperties item =>
      ProjectConnectionArgsPropertiesUnionAsNoneAuthTypeConnectionProperties(
        item,
      ),
    OAuth2AuthTypeConnectionProperties item =>
      ProjectConnectionArgsPropertiesUnionAsOAuth2AuthTypeConnectionProperties(
        item,
      ),
    PATAuthTypeConnectionProperties item =>
      ProjectConnectionArgsPropertiesUnionAsPATAuthTypeConnectionProperties(
        item,
      ),
    SASAuthTypeConnectionProperties item =>
      ProjectConnectionArgsPropertiesUnionAsSASAuthTypeConnectionProperties(
        item,
      ),
    ServicePrincipalAuthTypeConnectionProperties item =>
      ProjectConnectionArgsPropertiesUnionAsServicePrincipalAuthTypeConnectionProperties(
        item,
      ),
    UsernamePasswordAuthTypeConnectionProperties item =>
      ProjectConnectionArgsPropertiesUnionAsUsernamePasswordAuthTypeConnectionProperties(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ProjectConnectionArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ProjectConnectionArgsPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['authType']) {
    'AAD' =>
      ProjectConnectionArgsPropertiesUnionAsAADAuthTypeConnectionProperties(
        AADAuthTypeConnectionProperties.fromMap(map),
      ),
    'AccessKey' =>
      ProjectConnectionArgsPropertiesUnionAsAccessKeyAuthTypeConnectionProperties(
        AccessKeyAuthTypeConnectionProperties.fromMap(map),
      ),
    'AccountKey' =>
      ProjectConnectionArgsPropertiesUnionAsAccountKeyAuthTypeConnectionProperties(
        AccountKeyAuthTypeConnectionProperties.fromMap(map),
      ),
    'ApiKey' =>
      ProjectConnectionArgsPropertiesUnionAsApiKeyAuthConnectionProperties(
        ApiKeyAuthConnectionProperties.fromMap(map),
      ),
    'CustomKeys' =>
      ProjectConnectionArgsPropertiesUnionAsCustomKeysConnectionProperties(
        CustomKeysConnectionProperties.fromMap(map),
      ),
    'ManagedIdentity' =>
      ProjectConnectionArgsPropertiesUnionAsManagedIdentityAuthTypeConnectionProperties(
        ManagedIdentityAuthTypeConnectionProperties.fromMap(map),
      ),
    'None' =>
      ProjectConnectionArgsPropertiesUnionAsNoneAuthTypeConnectionProperties(
        NoneAuthTypeConnectionProperties.fromMap(map),
      ),
    'OAuth2' =>
      ProjectConnectionArgsPropertiesUnionAsOAuth2AuthTypeConnectionProperties(
        OAuth2AuthTypeConnectionProperties.fromMap(map),
      ),
    'PAT' =>
      ProjectConnectionArgsPropertiesUnionAsPATAuthTypeConnectionProperties(
        PATAuthTypeConnectionProperties.fromMap(map),
      ),
    'SAS' =>
      ProjectConnectionArgsPropertiesUnionAsSASAuthTypeConnectionProperties(
        SASAuthTypeConnectionProperties.fromMap(map),
      ),
    'ServicePrincipal' =>
      ProjectConnectionArgsPropertiesUnionAsServicePrincipalAuthTypeConnectionProperties(
        ServicePrincipalAuthTypeConnectionProperties.fromMap(map),
      ),
    'UsernamePassword' =>
      ProjectConnectionArgsPropertiesUnionAsUsernamePasswordAuthTypeConnectionProperties(
        UsernamePasswordAuthTypeConnectionProperties.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ProjectConnectionArgsPropertiesUnion discriminator',
    ),
  };
}

final class const ProjectConnectionArgsPropertiesUnionAsAADAuthTypeConnectionProperties(
  final AADAuthTypeConnectionProperties value,
) extends ProjectConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'AAD', ...value.toMap()};
}

final class const ProjectConnectionArgsPropertiesUnionAsAccessKeyAuthTypeConnectionProperties(
  final AccessKeyAuthTypeConnectionProperties value,
) extends ProjectConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'AccessKey', ...value.toMap()};
}

final class const ProjectConnectionArgsPropertiesUnionAsAccountKeyAuthTypeConnectionProperties(
  final AccountKeyAuthTypeConnectionProperties value,
) extends ProjectConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'AccountKey', ...value.toMap()};
}

final class const ProjectConnectionArgsPropertiesUnionAsApiKeyAuthConnectionProperties(
  final ApiKeyAuthConnectionProperties value,
) extends ProjectConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'ApiKey', ...value.toMap()};
}

final class const ProjectConnectionArgsPropertiesUnionAsCustomKeysConnectionProperties(
  final CustomKeysConnectionProperties value,
) extends ProjectConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'CustomKeys', ...value.toMap()};
}

final class const ProjectConnectionArgsPropertiesUnionAsManagedIdentityAuthTypeConnectionProperties(
  final ManagedIdentityAuthTypeConnectionProperties value,
) extends ProjectConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'ManagedIdentity',
    ...value.toMap(),
  };
}

final class const ProjectConnectionArgsPropertiesUnionAsNoneAuthTypeConnectionProperties(
  final NoneAuthTypeConnectionProperties value,
) extends ProjectConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'None', ...value.toMap()};
}

final class const ProjectConnectionArgsPropertiesUnionAsOAuth2AuthTypeConnectionProperties(
  final OAuth2AuthTypeConnectionProperties value,
) extends ProjectConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'OAuth2', ...value.toMap()};
}

final class const ProjectConnectionArgsPropertiesUnionAsPATAuthTypeConnectionProperties(
  final PATAuthTypeConnectionProperties value,
) extends ProjectConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'PAT', ...value.toMap()};
}

final class const ProjectConnectionArgsPropertiesUnionAsSASAuthTypeConnectionProperties(
  final SASAuthTypeConnectionProperties value,
) extends ProjectConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'SAS', ...value.toMap()};
}

final class const ProjectConnectionArgsPropertiesUnionAsServicePrincipalAuthTypeConnectionProperties(
  final ServicePrincipalAuthTypeConnectionProperties value,
) extends ProjectConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'ServicePrincipal',
    ...value.toMap(),
  };
}

final class const ProjectConnectionArgsPropertiesUnionAsUsernamePasswordAuthTypeConnectionProperties(
  final UsernamePasswordAuthTypeConnectionProperties value,
) extends ProjectConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'UsernamePassword',
    ...value.toMap(),
  };
}
