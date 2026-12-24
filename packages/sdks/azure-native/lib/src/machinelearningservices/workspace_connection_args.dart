import 'package:pulumi/pulumi.dart' as pulumi;

import 'aadauth_type_workspace_connection_properties.dart';
import 'access_key_auth_type_workspace_connection_properties.dart';
import 'account_key_auth_type_workspace_connection_properties.dart';
import 'api_key_auth_workspace_connection_properties.dart';
import 'custom_keys_workspace_connection_properties.dart';
import 'managed_identity_auth_type_workspace_connection_properties.dart';
import 'none_auth_type_workspace_connection_properties.dart';
import 'oauth2_auth_type_workspace_connection_properties.dart';
import 'patauth_type_workspace_connection_properties.dart';
import 'sasauth_type_workspace_connection_properties.dart';
import 'service_principal_auth_type_workspace_connection_properties.dart';
import 'username_password_auth_type_workspace_connection_properties.dart';

/// {@template pulumi_machinelearningservices_workspace_connection_args_doc}
/// The set of arguments for WorkspaceConnection.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_workspace_connection_args_doc}
class const WorkspaceConnectionArgs({
  /// Friendly name of the workspace connection
  final pulumi.Input<String?>? connectionName,
  required final pulumi.Input<dynamic> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Azure Machine Learning Workspace Name
  required final pulumi.Input<String> workspaceName,
}) {
  /// Typed view of [properties].
  pulumi.Output<WorkspaceConnectionArgsPropertiesUnion> get propertiesValue =>
      pulumi.decodeUnionInput<WorkspaceConnectionArgsPropertiesUnion>(
        properties,
        WorkspaceConnectionArgsPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionName': ?connectionName,
      'properties': properties,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionName: pulumi.decodeOptionalInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'authType' wire property.
sealed class WorkspaceConnectionArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    WorkspaceConnectionArgsPropertiesUnion item => item,
    AADAuthTypeWorkspaceConnectionProperties item =>
      WorkspaceConnectionArgsPropertiesUnionAsAADAuthTypeWorkspaceConnectionProperties(
        item,
      ),
    AccessKeyAuthTypeWorkspaceConnectionProperties item =>
      WorkspaceConnectionArgsPropertiesUnionAsAccessKeyAuthTypeWorkspaceConnectionProperties(
        item,
      ),
    AccountKeyAuthTypeWorkspaceConnectionProperties item =>
      WorkspaceConnectionArgsPropertiesUnionAsAccountKeyAuthTypeWorkspaceConnectionProperties(
        item,
      ),
    ApiKeyAuthWorkspaceConnectionProperties item =>
      WorkspaceConnectionArgsPropertiesUnionAsApiKeyAuthWorkspaceConnectionProperties(
        item,
      ),
    CustomKeysWorkspaceConnectionProperties item =>
      WorkspaceConnectionArgsPropertiesUnionAsCustomKeysWorkspaceConnectionProperties(
        item,
      ),
    ManagedIdentityAuthTypeWorkspaceConnectionProperties item =>
      WorkspaceConnectionArgsPropertiesUnionAsManagedIdentityAuthTypeWorkspaceConnectionProperties(
        item,
      ),
    NoneAuthTypeWorkspaceConnectionProperties item =>
      WorkspaceConnectionArgsPropertiesUnionAsNoneAuthTypeWorkspaceConnectionProperties(
        item,
      ),
    OAuth2AuthTypeWorkspaceConnectionProperties item =>
      WorkspaceConnectionArgsPropertiesUnionAsOAuth2AuthTypeWorkspaceConnectionProperties(
        item,
      ),
    PATAuthTypeWorkspaceConnectionProperties item =>
      WorkspaceConnectionArgsPropertiesUnionAsPATAuthTypeWorkspaceConnectionProperties(
        item,
      ),
    SASAuthTypeWorkspaceConnectionProperties item =>
      WorkspaceConnectionArgsPropertiesUnionAsSASAuthTypeWorkspaceConnectionProperties(
        item,
      ),
    ServicePrincipalAuthTypeWorkspaceConnectionProperties item =>
      WorkspaceConnectionArgsPropertiesUnionAsServicePrincipalAuthTypeWorkspaceConnectionProperties(
        item,
      ),
    UsernamePasswordAuthTypeWorkspaceConnectionProperties item =>
      WorkspaceConnectionArgsPropertiesUnionAsUsernamePasswordAuthTypeWorkspaceConnectionProperties(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      WorkspaceConnectionArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid WorkspaceConnectionArgsPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['authType']) {
    'AAD' =>
      WorkspaceConnectionArgsPropertiesUnionAsAADAuthTypeWorkspaceConnectionProperties(
        AADAuthTypeWorkspaceConnectionProperties.fromMap(map),
      ),
    'AccessKey' =>
      WorkspaceConnectionArgsPropertiesUnionAsAccessKeyAuthTypeWorkspaceConnectionProperties(
        AccessKeyAuthTypeWorkspaceConnectionProperties.fromMap(map),
      ),
    'AccountKey' =>
      WorkspaceConnectionArgsPropertiesUnionAsAccountKeyAuthTypeWorkspaceConnectionProperties(
        AccountKeyAuthTypeWorkspaceConnectionProperties.fromMap(map),
      ),
    'ApiKey' =>
      WorkspaceConnectionArgsPropertiesUnionAsApiKeyAuthWorkspaceConnectionProperties(
        ApiKeyAuthWorkspaceConnectionProperties.fromMap(map),
      ),
    'CustomKeys' =>
      WorkspaceConnectionArgsPropertiesUnionAsCustomKeysWorkspaceConnectionProperties(
        CustomKeysWorkspaceConnectionProperties.fromMap(map),
      ),
    'ManagedIdentity' =>
      WorkspaceConnectionArgsPropertiesUnionAsManagedIdentityAuthTypeWorkspaceConnectionProperties(
        ManagedIdentityAuthTypeWorkspaceConnectionProperties.fromMap(map),
      ),
    'None' =>
      WorkspaceConnectionArgsPropertiesUnionAsNoneAuthTypeWorkspaceConnectionProperties(
        NoneAuthTypeWorkspaceConnectionProperties.fromMap(map),
      ),
    'OAuth2' =>
      WorkspaceConnectionArgsPropertiesUnionAsOAuth2AuthTypeWorkspaceConnectionProperties(
        OAuth2AuthTypeWorkspaceConnectionProperties.fromMap(map),
      ),
    'PAT' =>
      WorkspaceConnectionArgsPropertiesUnionAsPATAuthTypeWorkspaceConnectionProperties(
        PATAuthTypeWorkspaceConnectionProperties.fromMap(map),
      ),
    'SAS' =>
      WorkspaceConnectionArgsPropertiesUnionAsSASAuthTypeWorkspaceConnectionProperties(
        SASAuthTypeWorkspaceConnectionProperties.fromMap(map),
      ),
    'ServicePrincipal' =>
      WorkspaceConnectionArgsPropertiesUnionAsServicePrincipalAuthTypeWorkspaceConnectionProperties(
        ServicePrincipalAuthTypeWorkspaceConnectionProperties.fromMap(map),
      ),
    'UsernamePassword' =>
      WorkspaceConnectionArgsPropertiesUnionAsUsernamePasswordAuthTypeWorkspaceConnectionProperties(
        UsernamePasswordAuthTypeWorkspaceConnectionProperties.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown WorkspaceConnectionArgsPropertiesUnion discriminator',
    ),
  };
}

final class const WorkspaceConnectionArgsPropertiesUnionAsAADAuthTypeWorkspaceConnectionProperties(
  final AADAuthTypeWorkspaceConnectionProperties value,
) extends WorkspaceConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'AAD', ...value.toMap()};
}

final class const WorkspaceConnectionArgsPropertiesUnionAsAccessKeyAuthTypeWorkspaceConnectionProperties(
  final AccessKeyAuthTypeWorkspaceConnectionProperties value,
) extends WorkspaceConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'AccessKey', ...value.toMap()};
}

final class const WorkspaceConnectionArgsPropertiesUnionAsAccountKeyAuthTypeWorkspaceConnectionProperties(
  final AccountKeyAuthTypeWorkspaceConnectionProperties value,
) extends WorkspaceConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'AccountKey', ...value.toMap()};
}

final class const WorkspaceConnectionArgsPropertiesUnionAsApiKeyAuthWorkspaceConnectionProperties(
  final ApiKeyAuthWorkspaceConnectionProperties value,
) extends WorkspaceConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'ApiKey', ...value.toMap()};
}

final class const WorkspaceConnectionArgsPropertiesUnionAsCustomKeysWorkspaceConnectionProperties(
  final CustomKeysWorkspaceConnectionProperties value,
) extends WorkspaceConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'CustomKeys', ...value.toMap()};
}

final class const WorkspaceConnectionArgsPropertiesUnionAsManagedIdentityAuthTypeWorkspaceConnectionProperties(
  final ManagedIdentityAuthTypeWorkspaceConnectionProperties value,
) extends WorkspaceConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'ManagedIdentity',
    ...value.toMap(),
  };
}

final class const WorkspaceConnectionArgsPropertiesUnionAsNoneAuthTypeWorkspaceConnectionProperties(
  final NoneAuthTypeWorkspaceConnectionProperties value,
) extends WorkspaceConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'None', ...value.toMap()};
}

final class const WorkspaceConnectionArgsPropertiesUnionAsOAuth2AuthTypeWorkspaceConnectionProperties(
  final OAuth2AuthTypeWorkspaceConnectionProperties value,
) extends WorkspaceConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'OAuth2', ...value.toMap()};
}

final class const WorkspaceConnectionArgsPropertiesUnionAsPATAuthTypeWorkspaceConnectionProperties(
  final PATAuthTypeWorkspaceConnectionProperties value,
) extends WorkspaceConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'PAT', ...value.toMap()};
}

final class const WorkspaceConnectionArgsPropertiesUnionAsSASAuthTypeWorkspaceConnectionProperties(
  final SASAuthTypeWorkspaceConnectionProperties value,
) extends WorkspaceConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'authType': 'SAS', ...value.toMap()};
}

final class const WorkspaceConnectionArgsPropertiesUnionAsServicePrincipalAuthTypeWorkspaceConnectionProperties(
  final ServicePrincipalAuthTypeWorkspaceConnectionProperties value,
) extends WorkspaceConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'ServicePrincipal',
    ...value.toMap(),
  };
}

final class const WorkspaceConnectionArgsPropertiesUnionAsUsernamePasswordAuthTypeWorkspaceConnectionProperties(
  final UsernamePasswordAuthTypeWorkspaceConnectionProperties value,
) extends WorkspaceConnectionArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authType': 'UsernamePassword',
    ...value.toMap(),
  };
}
