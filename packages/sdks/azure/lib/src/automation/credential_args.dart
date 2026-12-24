// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automation_credential_credential_args_doc}
/// The set of arguments for Credential.
/// {@endtemplate}
/// {@macro pulumi_automation_credential_credential_args_doc}
class const CredentialArgs({
  /// The name of the automation account in which the Credential is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> automationAccountName,

  /// The description associated with this Automation Credential.
  final pulumi.Input<String?>? description,

  /// Specifies the name of the Credential. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The password associated with this Automation Credential.
  required final pulumi.Input<String> password,

  /// The name of the resource group in which the Credential is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The username associated with this Automation Credential.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'description': ?description,
      'name': ?name,
      'password': password,
      'resourceGroupName': resourceGroupName,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
