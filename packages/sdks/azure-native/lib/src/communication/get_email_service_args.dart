// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_communication_get_email_service_args_doc}
/// Arguments for getEmailService.
/// {@endtemplate}
/// {@macro pulumi_communication_get_email_service_args_doc}
class const GetEmailServiceArgs({
  /// The name of the EmailService resource.
  required final pulumi.Input<String> emailServiceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emailServiceName': emailServiceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emailServiceName: pulumi.decodeInput(
        map['emailServiceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
