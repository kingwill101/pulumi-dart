// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_testbase_get_credential_args_doc}
/// Arguments for getCredential.
/// {@endtemplate}
/// {@macro pulumi_testbase_get_credential_args_doc}
class const GetCredentialArgs({
  /// The credential resource name.
  required final pulumi.Input<String> credentialName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The resource name of the Test Base Account.
  required final pulumi.Input<String> testBaseAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentialName': credentialName,
      'resourceGroupName': resourceGroupName,
      'testBaseAccountName': testBaseAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialName: pulumi.decodeInput(
        map['credentialName'],
        pulumi.decodeString,
      ),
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
