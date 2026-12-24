// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workspace_connection_api_key.dart';

/// This connection type covers the generic ApiKey auth connection categories, for examples:
/// AzureOpenAI:
/// Category:= AzureOpenAI
/// AuthType:= ApiKey (as type discriminator)
/// Credentials:= {ApiKey} as Microsoft.MachineLearning.AccountRP.Contracts.WorkspaceConnection.ApiKey
/// Target:= {ApiBase}
///
/// CognitiveService:
/// Category:= CognitiveService
/// AuthType:= ApiKey (as type discriminator)
/// Credentials:= {SubscriptionKey} as Microsoft.MachineLearning.AccountRP.Contracts.WorkspaceConnection.ApiKey
/// Target:= ServiceRegion={serviceRegion}
///
/// CognitiveSearch:
/// Category:= CognitiveSearch
/// AuthType:= ApiKey (as type discriminator)
/// Credentials:= {Key} as Microsoft.MachineLearning.AccountRP.Contracts.WorkspaceConnection.ApiKey
/// Target:= {Endpoint}
///
/// Use Metadata property bag for ApiType, ApiVersion, Kind and other metadata fields
class const ApiKeyAuthWorkspaceConnectionProperties({
  /// Authentication type of the connection target
  /// Expected value is 'ApiKey'.
  required final pulumi.Input<String> authType,

  /// Category of the connection
  final pulumi.Input<dynamic>? category,

  /// Api key object for workspace connection credential.
  final pulumi.Input<WorkspaceConnectionApiKey?>? credentials,
  final pulumi.Input<String?>? error,
  final pulumi.Input<String?>? expiryTime,
  final pulumi.Input<bool?>? isSharedToAll,

  /// Store user metadata for this connection
  final pulumi.Input<Map<String, String>?>? metadata,
  final pulumi.Input<dynamic>? peRequirement,
  final pulumi.Input<dynamic>? peStatus,
  final pulumi.Input<List<String>?>? sharedUserList,
  final pulumi.Input<String?>? target,
  final pulumi.Input<bool?>? useWorkspaceManagedIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authType': authType,
      'category': ?category,
      'credentials':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceConnectionApiKey,
            Map<String, dynamic>
          >(credentials, (value) => value.toMap()),
      'error': ?error,
      'expiryTime': ?expiryTime,
      'isSharedToAll': ?isSharedToAll,
      'metadata': ?metadata,
      'peRequirement': ?peRequirement,
      'peStatus': ?peStatus,
      'sharedUserList': ?sharedUserList,
      'target': ?target,
      'useWorkspaceManagedIdentity': ?useWorkspaceManagedIdentity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authType: pulumi.decodeInput(map['authType'], pulumi.decodeString),
      category: pulumi.decodeOptionalInput(map['category'], (value) => value),
      credentials: pulumi.decodeOptionalObjectInput(
        map['credentials'],
        WorkspaceConnectionApiKey.fromMap,
      ),
      error: pulumi.decodeOptionalInput(map['error'], pulumi.decodeString),
      expiryTime: pulumi.decodeOptionalInput(
        map['expiryTime'],
        pulumi.decodeString,
      ),
      isSharedToAll: pulumi.decodeOptionalInput(
        map['isSharedToAll'],
        pulumi.decodeBool,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      peRequirement: pulumi.decodeOptionalInput(
        map['peRequirement'],
        (value) => value,
      ),
      peStatus: pulumi.decodeOptionalInput(map['peStatus'], (value) => value),
      sharedUserList: pulumi.decodeOptionalInput(
        map['sharedUserList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
      useWorkspaceManagedIdentity: pulumi.decodeOptionalInput(
        map['useWorkspaceManagedIdentity'],
        pulumi.decodeBool,
      ),
    );
  }
}
