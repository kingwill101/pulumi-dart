// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'email_template_parameters_contract_properties.dart';

/// {@template pulumi_apimanagement_email_template_args_doc}
/// The set of arguments for EmailTemplate.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_email_template_args_doc}
class const EmailTemplateArgs({
  /// Email Template Body. This should be a valid XDocument
  final pulumi.Input<String?>? body,

  /// Description of the Email Template.
  final pulumi.Input<String?>? description,

  /// Email Template Parameter values.
  final pulumi.Input<List<EmailTemplateParametersContractProperties>?>?
  parameters,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Subject of the Template.
  final pulumi.Input<String?>? subject,

  /// Email Template Name Identifier.
  final pulumi.Input<String?>? templateName,

  /// Title of the Template.
  final pulumi.Input<String?>? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'body': ?body,
      'description': ?description,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<EmailTemplateParametersContractProperties>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  EmailTemplateParametersContractProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'subject': ?subject,
      'templateName': ?templateName,
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      body: pulumi.decodeOptionalInput(map['body'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          EmailTemplateParametersContractProperties.fromMap,
        ),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      subject: pulumi.decodeOptionalInput(map['subject'], pulumi.decodeString),
      templateName: pulumi.decodeOptionalInput(
        map['templateName'],
        pulumi.decodeString,
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
    );
  }
}
