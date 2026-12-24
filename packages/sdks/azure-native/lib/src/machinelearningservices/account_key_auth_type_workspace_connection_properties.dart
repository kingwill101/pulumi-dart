// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workspace_connection_account_key.dart';

/// This connection type covers the account key connection for Azure storage
class const AccountKeyAuthTypeWorkspaceConnectionProperties({
  /// Authentication type of the connection target
  /// Expected value is 'AccountKey'.
  required final pulumi.Input<String> authType,

  /// Category of the connection
  final pulumi.Input<dynamic>? category,

  /// Account key object for workspace connection credential.
  final pulumi.Input<WorkspaceConnectionAccountKey?>? credentials,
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
            WorkspaceConnectionAccountKey,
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
        WorkspaceConnectionAccountKey.fromMap,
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
