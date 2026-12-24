// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_communication_get_smtp_username_args_doc}
/// Arguments for getSmtpUsername.
/// {@endtemplate}
/// {@macro pulumi_communication_get_smtp_username_args_doc}
class const GetSmtpUsernameArgs({
  /// The name of the CommunicationService resource.
  required final pulumi.Input<String> communicationServiceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the SmtpUsernameResource.
  required final pulumi.Input<String> smtpUsername,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'communicationServiceName': communicationServiceName,
      'resourceGroupName': resourceGroupName,
      'smtpUsername': smtpUsername,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      communicationServiceName: pulumi.decodeInput(
        map['communicationServiceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      smtpUsername: pulumi.decodeInput(
        map['smtpUsername'],
        pulumi.decodeString,
      ),
    );
  }
}
