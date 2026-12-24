// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact_response.dart';
import 'external_documentation_response.dart';
import 'license_response.dart';
import 'system_data_response.dart';
import 'terms_of_service_response.dart';

/// Result data returned by getApi.
class const GetApiResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The set of contacts
  final List<ContactResponse>? contacts,

  /// The custom metadata defined for API catalog entities.
  final dynamic customProperties,

  /// Description of the API.
  final String? description,

  /// The set of external documentation
  final List<ExternalDocumentationResponse>? externalDocumentation,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Kind of API. For example, REST or GraphQL.
  final String? kind,

  /// The license information for the API.
  final LicenseResponse? license,

  /// Current lifecycle stage of the API.
  final String? lifecycleStage,

  /// The name of the resource
  final String? name,

  /// Short description of the API.
  final String? summary,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Terms of service for the API.
  final TermsOfServiceResponse? termsOfService,

  /// API title.
  final String? title,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'contacts': ?switch (contacts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ContactResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'customProperties': ?customProperties,
      'description': ?description,
      'externalDocumentation': ?switch (externalDocumentation) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ExternalDocumentationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'kind': ?kind,
      'license': ?license?.toMap(),
      'lifecycleStage': ?lifecycleStage,
      'name': ?name,
      'summary': ?summary,
      'systemData': ?systemData?.toMap(),
      'termsOfService': ?termsOfService?.toMap(),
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
      contacts: pulumi.decodeOptional(
        map['contacts'],
        (value) => pulumi.decodeObjectList(value, ContactResponse.fromMap),
      ),
      customProperties: pulumi.decodeOptional(
        map['customProperties'],
        (value) => value,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      externalDocumentation: pulumi.decodeOptional(
        map['externalDocumentation'],
        (value) => pulumi.decodeObjectList(
          value,
          ExternalDocumentationResponse.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      license: pulumi.decodeNullableObject(
        map['license'],
        LicenseResponse.fromMap,
      ),
      lifecycleStage: pulumi.decodeOptional(
        map['lifecycleStage'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      summary: pulumi.decodeOptional(map['summary'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      termsOfService: pulumi.decodeNullableObject(
        map['termsOfService'],
        TermsOfServiceResponse.fromMap,
      ),
      title: pulumi.decodeOptional(map['title'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
