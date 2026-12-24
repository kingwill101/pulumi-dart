// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'email_template_parameters_contract_properties_response.dart';

/// Result data returned by getEmailTemplate.
class const GetEmailTemplateResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Email Template Body. This should be a valid XDocument
  final String? body,

  /// Description of the Email Template.
  final String? description,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Whether the template is the default template provided by API Management or has been edited.
  final bool? isDefault,

  /// The name of the resource
  final String? name,

  /// Email Template Parameter values.
  final List<EmailTemplateParametersContractPropertiesResponse>? parameters,

  /// Subject of the Template.
  final String? subject,

  /// Title of the Template.
  final String? title,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'body': ?body,
      'description': ?description,
      'id': ?id,
      'isDefault': ?isDefault,
      'name': ?name,
      'parameters': ?switch (parameters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            EmailTemplateParametersContractPropertiesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'subject': ?subject,
      'title': ?title,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      body: pulumi.decodeOptional(map['body'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isDefault: pulumi.decodeOptional(map['isDefault'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          EmailTemplateParametersContractPropertiesResponse.fromMap,
        ),
      ),
      subject: pulumi.decodeOptional(map['subject'], pulumi.decodeString),
      title: pulumi.decodeOptional(map['title'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
