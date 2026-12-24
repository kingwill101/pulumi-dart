// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workspace_connection_oauth2_response.dart';

class const OAuth2AuthTypeWorkspaceConnectionPropertiesResponse({
  /// Authentication type of the connection target
  /// Expected value is 'OAuth2'.
  required final pulumi.Input<String> authType,

  /// Category of the connection
  final pulumi.Input<String?>? category,

  /// A type definition that refers the id to an Azure Resource Manager resource.
  required final pulumi.Input<String> createdByWorkspaceArmId,

  /// ClientId and ClientSecret are required. Other properties are optional
  /// depending on each OAuth2 provider's implementation.
  final pulumi.Input<WorkspaceConnectionOAuth2Response?>? credentials,
  final pulumi.Input<String?>? error,
  final pulumi.Input<String?>? expiryTime,

  /// Group based on connection category
  required final pulumi.Input<String> group,
  final pulumi.Input<bool?>? isSharedToAll,

  /// Store user metadata for this connection
  final pulumi.Input<Map<String, String>?>? metadata,
  final pulumi.Input<String?>? peRequirement,
  final pulumi.Input<String?>? peStatus,
  final pulumi.Input<List<String>?>? sharedUserList,
  final pulumi.Input<String?>? target,
  final pulumi.Input<bool?>? useWorkspaceManagedIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authType': authType,
      'category': ?category,
      'createdByWorkspaceArmId': createdByWorkspaceArmId,
      'credentials':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceConnectionOAuth2Response,
            Map<String, dynamic>
          >(credentials, (value) => value.toMap()),
      'error': ?error,
      'expiryTime': ?expiryTime,
      'group': group,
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
      category: pulumi.decodeOptionalInput(
        map['category'],
        pulumi.decodeString,
      ),
      createdByWorkspaceArmId: pulumi.decodeInput(
        map['createdByWorkspaceArmId'],
        pulumi.decodeString,
      ),
      credentials: pulumi.decodeOptionalObjectInput(
        map['credentials'],
        WorkspaceConnectionOAuth2Response.fromMap,
      ),
      error: pulumi.decodeOptionalInput(map['error'], pulumi.decodeString),
      expiryTime: pulumi.decodeOptionalInput(
        map['expiryTime'],
        pulumi.decodeString,
      ),
      group: pulumi.decodeInput(map['group'], pulumi.decodeString),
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
        pulumi.decodeString,
      ),
      peStatus: pulumi.decodeOptionalInput(
        map['peStatus'],
        pulumi.decodeString,
      ),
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
