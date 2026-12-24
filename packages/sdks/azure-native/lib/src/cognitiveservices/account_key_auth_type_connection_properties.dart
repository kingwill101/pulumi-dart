// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_account_key.dart';

/// This connection type covers the account key connection for Azure storage
class const AccountKeyAuthTypeConnectionProperties({
  /// Authentication type of the connection target
  /// Expected value is 'AccountKey'.
  required final pulumi.Input<String> authType,

  /// Category of the connection
  final pulumi.Input<dynamic>? category,

  /// Account key object for connection credential.
  final pulumi.Input<ConnectionAccountKey?>? credentials,

  /// Provides the error message if the connection fails
  final pulumi.Input<String?>? error,
  final pulumi.Input<String?>? expiryTime,
  final pulumi.Input<bool?>? isSharedToAll,

  /// Store user metadata for this connection
  final pulumi.Input<Map<String, String>?>? metadata,

  /// Specifies how private endpoints are used with this connection: 'Required', 'NotRequired', or 'NotApplicable'.
  final pulumi.Input<dynamic>? peRequirement,

  /// Specifies the status of private endpoints for this connection: 'Inactive', 'Active', or 'NotApplicable'.
  final pulumi.Input<dynamic>? peStatus,
  final pulumi.Input<List<String>?>? sharedUserList,

  /// The connection URL to be used.
  final pulumi.Input<String?>? target,
  final pulumi.Input<bool?>? useWorkspaceManagedIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authType': authType,
      'category': ?category,
      'credentials':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionAccountKey,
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
        ConnectionAccountKey.fromMap,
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
