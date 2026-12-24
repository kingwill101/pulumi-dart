// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_testbase_credential_args_doc}
/// The set of arguments for Credential.
/// {@endtemplate}
/// {@macro pulumi_testbase_credential_args_doc}
class const CredentialArgs({
  /// The credential resource name.
  final pulumi.Input<String?>? credentialName,

  /// Credential type.
  required final pulumi.Input<dynamic> credentialType,

  /// Credential display name.
  required final pulumi.Input<String> displayName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The resource name of the Test Base Account.
  required final pulumi.Input<String> testBaseAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentialName': ?credentialName,
      'credentialType': credentialType,
      'displayName': displayName,
      'resourceGroupName': resourceGroupName,
      'testBaseAccountName': testBaseAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialName: pulumi.decodeOptionalInput(
        map['credentialName'],
        pulumi.decodeString,
      ),
      credentialType: pulumi.decodeInput(
        map['credentialType'],
        (value) => value,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      testBaseAccountName: pulumi.decodeInput(
        map['testBaseAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
