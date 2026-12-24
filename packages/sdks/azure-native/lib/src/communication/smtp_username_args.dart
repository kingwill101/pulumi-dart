// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_communication_smtp_username_args_doc}
/// The set of arguments for SmtpUsername.
/// {@endtemplate}
/// {@macro pulumi_communication_smtp_username_args_doc}
class const SmtpUsernameArgs({
  /// The name of the CommunicationService resource.
  required final pulumi.Input<String> communicationServiceName,

  /// The application Id for the linked Entra Application.
  required final pulumi.Input<String> entraApplicationId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the SmtpUsernameResource.
  final pulumi.Input<String?>? smtpUsername,

  /// The tenant of the linked Entra Application.
  required final pulumi.Input<String> tenantId,

  /// The SMTP username. Could be free form or in the email address format.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'communicationServiceName': communicationServiceName,
      'entraApplicationId': entraApplicationId,
      'resourceGroupName': resourceGroupName,
      'smtpUsername': ?smtpUsername,
      'tenantId': tenantId,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      communicationServiceName: pulumi.decodeInput(
        map['communicationServiceName'],
        pulumi.decodeString,
      ),
      entraApplicationId: pulumi.decodeInput(
        map['entraApplicationId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      smtpUsername: pulumi.decodeOptionalInput(
        map['smtpUsername'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
