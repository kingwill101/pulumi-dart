// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_communication_sender_username_args_doc}
/// The set of arguments for SenderUsername.
/// {@endtemplate}
/// {@macro pulumi_communication_sender_username_args_doc}
class const SenderUsernameArgs({
  /// The display name for the senderUsername.
  final pulumi.Input<String?>? displayName,

  /// The name of the Domains resource.
  required final pulumi.Input<String> domainName,

  /// The name of the EmailService resource.
  required final pulumi.Input<String> emailServiceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The valid sender Username.
  final pulumi.Input<String?>? senderUsername,

  /// A sender senderUsername to be used when sending emails.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'domainName': domainName,
      'emailServiceName': emailServiceName,
      'resourceGroupName': resourceGroupName,
      'senderUsername': ?senderUsername,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      emailServiceName: pulumi.decodeInput(
        map['emailServiceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      senderUsername: pulumi.decodeOptionalInput(
        map['senderUsername'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
