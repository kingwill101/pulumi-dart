// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'transparent_data_encryption_state.dart';

/// {@template pulumi_sql_transparent_data_encryption_args_doc}
/// The set of arguments for TransparentDataEncryption.
/// {@endtemplate}
/// {@macro pulumi_sql_transparent_data_encryption_args_doc}
class const TransparentDataEncryptionArgs({
  /// The name of the logical database for which the security alert policy is defined.
  required final pulumi.Input<String> databaseName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// Specifies the state of the transparent data encryption.
  required final pulumi.Input<TransparentDataEncryptionState> state,

  /// The name of the transparent data encryption configuration.
  final pulumi.Input<String?>? tdeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': databaseName,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'state':
          pulumi.Input.mapInputValue<TransparentDataEncryptionState, String>(
            state,
            (value) => value.wireValue,
          ),
      'tdeName': ?tdeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      state: pulumi.decodeEnumInput(
        map['state'],
        TransparentDataEncryptionState.fromValue,
      ),
      tdeName: pulumi.decodeOptionalInput(map['tdeName'], pulumi.decodeString),
    );
  }
}
