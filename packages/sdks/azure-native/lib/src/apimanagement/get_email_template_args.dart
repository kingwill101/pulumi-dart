// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_get_email_template_args_doc}
/// Arguments for getEmailTemplate.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_get_email_template_args_doc}
class const GetEmailTemplateArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Email Template Name Identifier.
  required final pulumi.Input<String> templateName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'templateName': templateName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      templateName: pulumi.decodeInput(
        map['templateName'],
        pulumi.decodeString,
      ),
    );
  }
}
