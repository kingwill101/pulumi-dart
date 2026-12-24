// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption.dart';
import 'fhir_service_acr_configuration.dart';
import 'fhir_service_authentication_configuration.dart';
import 'fhir_service_cors_configuration.dart';
import 'fhir_service_export_configuration.dart';
import 'fhir_service_import_configuration.dart';
import 'implementation_guides_configuration.dart';
import 'resource_version_policy_configuration.dart';
import 'service_managed_identity_identity.dart';

/// {@template pulumi_healthcareapis_fhir_service_args_doc}
/// The set of arguments for FhirService.
/// {@endtemplate}
/// {@macro pulumi_healthcareapis_fhir_service_args_doc}
class const FhirServiceArgs({
  /// Fhir Service Azure container registry configuration.
  final pulumi.Input<FhirServiceAcrConfiguration?>? acrConfiguration,

  /// Fhir Service authentication configuration.
  final pulumi.Input<FhirServiceAuthenticationConfiguration?>?
  authenticationConfiguration,

  /// Fhir Service Cors configuration.
  final pulumi.Input<FhirServiceCorsConfiguration?>? corsConfiguration,

  /// The encryption settings of the FHIR service
  final pulumi.Input<Encryption?>? encryption,

  /// Fhir Service export configuration.
  final pulumi.Input<FhirServiceExportConfiguration?>? exportConfiguration,

  /// The name of FHIR Service resource.
  final pulumi.Input<String?>? fhirServiceName,

  /// Setting indicating whether the service has a managed identity associated with it.
  final pulumi.Input<ServiceManagedIdentityIdentity?>? identity,

  /// Implementation Guides configuration.
  final pulumi.Input<ImplementationGuidesConfiguration?>?
  implementationGuidesConfiguration,

  /// Fhir Service import configuration.
  final pulumi.Input<FhirServiceImportConfiguration?>? importConfiguration,

  /// The kind of the service.
  final pulumi.Input<dynamic>? kind,

  /// The resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource group that contains the service instance.
  required final pulumi.Input<String> resourceGroupName,

  /// Determines tracking of history for resources.
  final pulumi.Input<ResourceVersionPolicyConfiguration?>?
  resourceVersionPolicyConfiguration,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of workspace resource.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acrConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FhirServiceAcrConfiguration,
            Map<String, dynamic>
          >(acrConfiguration, (value) => value.toMap()),
      'authenticationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FhirServiceAuthenticationConfiguration,
            Map<String, dynamic>
          >(authenticationConfiguration, (value) => value.toMap()),
      'corsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FhirServiceCorsConfiguration,
            Map<String, dynamic>
          >(corsConfiguration, (value) => value.toMap()),
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<Encryption, Map<String, dynamic>>(
            encryption,
            (value) => value.toMap(),
          ),
      'exportConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FhirServiceExportConfiguration,
            Map<String, dynamic>
          >(exportConfiguration, (value) => value.toMap()),
      'fhirServiceName': ?fhirServiceName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceManagedIdentityIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'implementationGuidesConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ImplementationGuidesConfiguration,
            Map<String, dynamic>
          >(implementationGuidesConfiguration, (value) => value.toMap()),
      'importConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FhirServiceImportConfiguration,
            Map<String, dynamic>
          >(importConfiguration, (value) => value.toMap()),
      'kind': ?kind,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'resourceVersionPolicyConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceVersionPolicyConfiguration,
            Map<String, dynamic>
          >(resourceVersionPolicyConfiguration, (value) => value.toMap()),
      'tags': ?tags,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acrConfiguration: pulumi.decodeOptionalObjectInput(
        map['acrConfiguration'],
        FhirServiceAcrConfiguration.fromMap,
      ),
      authenticationConfiguration: pulumi.decodeOptionalObjectInput(
        map['authenticationConfiguration'],
        FhirServiceAuthenticationConfiguration.fromMap,
      ),
      corsConfiguration: pulumi.decodeOptionalObjectInput(
        map['corsConfiguration'],
        FhirServiceCorsConfiguration.fromMap,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        Encryption.fromMap,
      ),
      exportConfiguration: pulumi.decodeOptionalObjectInput(
        map['exportConfiguration'],
        FhirServiceExportConfiguration.fromMap,
      ),
      fhirServiceName: pulumi.decodeOptionalInput(
        map['fhirServiceName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ServiceManagedIdentityIdentity.fromMap,
      ),
      implementationGuidesConfiguration: pulumi.decodeOptionalObjectInput(
        map['implementationGuidesConfiguration'],
        ImplementationGuidesConfiguration.fromMap,
      ),
      importConfiguration: pulumi.decodeOptionalObjectInput(
        map['importConfiguration'],
        FhirServiceImportConfiguration.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], (value) => value),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceVersionPolicyConfiguration: pulumi.decodeOptionalObjectInput(
        map['resourceVersionPolicyConfiguration'],
        ResourceVersionPolicyConfiguration.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
