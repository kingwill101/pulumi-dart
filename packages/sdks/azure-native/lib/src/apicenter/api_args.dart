// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact.dart';
import 'external_documentation.dart';
import 'license.dart';
import 'terms_of_service.dart';

/// {@template pulumi_apicenter_api_args_doc}
/// The set of arguments for Api.
/// {@endtemplate}
/// {@macro pulumi_apicenter_api_args_doc}
class const ApiArgs({
  /// The name of the API.
  final pulumi.Input<String?>? apiName,

  /// The set of contacts
  final pulumi.Input<List<Contact>?>? contacts,

  /// The custom metadata defined for API catalog entities.
  final pulumi.Input<dynamic>? customProperties,

  /// Description of the API.
  final pulumi.Input<String?>? description,

  /// The set of external documentation
  final pulumi.Input<List<ExternalDocumentation>?>? externalDocumentation,

  /// Kind of API. For example, REST or GraphQL.
  required final pulumi.Input<dynamic> kind,

  /// The license information for the API.
  final pulumi.Input<License?>? license,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of Azure API Center service.
  required final pulumi.Input<String> serviceName,

  /// Short description of the API.
  final pulumi.Input<String?>? summary,

  /// Terms of service for the API.
  final pulumi.Input<TermsOfService?>? termsOfService,

  /// API title.
  required final pulumi.Input<String> title,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiName': ?apiName,
      'contacts':
          ?pulumi.Input.mapOptionalInputValue<
            List<Contact>,
            List<Map<String, dynamic>>
          >(
            contacts,
            (value) => pulumi.Input.encodeList<Contact, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'customProperties': ?customProperties,
      'description': ?description,
      'externalDocumentation':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExternalDocumentation>,
            List<Map<String, dynamic>>
          >(
            externalDocumentation,
            (value) =>
                pulumi.Input.encodeList<
                  ExternalDocumentation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kind': kind,
      'license':
          ?pulumi.Input.mapOptionalInputValue<License, Map<String, dynamic>>(
            license,
            (value) => value.toMap(),
          ),
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'summary': ?summary,
      'termsOfService':
          ?pulumi.Input.mapOptionalInputValue<
            TermsOfService,
            Map<String, dynamic>
          >(termsOfService, (value) => value.toMap()),
      'title': title,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiName: pulumi.decodeOptionalInput(map['apiName'], pulumi.decodeString),
      contacts: pulumi.decodeOptionalInput(
        map['contacts'],
        (value) => pulumi.decodeObjectList(value, Contact.fromMap),
      ),
      customProperties: pulumi.decodeOptionalInput(
        map['customProperties'],
        (value) => value,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      externalDocumentation: pulumi.decodeOptionalInput(
        map['externalDocumentation'],
        (value) =>
            pulumi.decodeObjectList(value, ExternalDocumentation.fromMap),
      ),
      kind: pulumi.decodeInput(map['kind'], (value) => value),
      license: pulumi.decodeOptionalObjectInput(
        map['license'],
        License.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      summary: pulumi.decodeOptionalInput(map['summary'], pulumi.decodeString),
      termsOfService: pulumi.decodeOptionalObjectInput(
        map['termsOfService'],
        TermsOfService.fromMap,
      ),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
