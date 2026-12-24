// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_determination_log_config_response.dart';
import 'consent_header_handling_response.dart';

/// Configures whether to enforce consent for the FHIR store and which consent enforcement version is being used.
class const ConsentConfigResponse({
  /// Optional. Specifies how the server logs the consent-aware requests. If not specified, the `AccessDeterminationLogConfig.LogLevel.MINIMUM` option is used.
  required final pulumi.Input<AccessDeterminationLogConfigResponse>
  accessDeterminationLogConfig,

  /// Optional. If set to true, when accessing FHIR resources, the consent headers provided using [SMART-on-FHIR](https://cloud.google.com/healthcare/private/docs/how-tos/smart-on-fhir) will be verified against consents given by patients. See the ConsentEnforcementVersion for the supported consent headers.
  required final pulumi.Input<bool> accessEnforced,

  /// Optional. Different options to configure the behaviour of the server when handling the `X-Consent-Scope` header.
  required final pulumi.Input<ConsentHeaderHandlingResponse>
  consentHeaderHandling,

  /// The versioned names of the enforced admin Consent resource(s), in the format `projects/{project_id}/locations/{location}/datasets/{dataset_id}/fhirStores/{fhir_store_id}/fhir/Consent/{resource_id}/_history/{version_id}`. For FHIR stores with `disable_resource_versioning=true`, the format is `projects/{project_id}/locations/{location}/datasets/{dataset_id}/fhirStores/{fhir_store_id}/fhir/Consent/{resource_id}`. This field can only be updated using ApplyAdminConsents.
  required final pulumi.Input<List<String>> enforcedAdminConsents,

  /// Specifies which consent enforcement version is being used for this FHIR store. This field can only be set once by either CreateFhirStore or UpdateFhirStore. After that, you must call ApplyConsents to change the version.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessDeterminationLogConfig':
          pulumi.Input.mapInputValue<
            AccessDeterminationLogConfigResponse,
            Map<String, dynamic>
          >(accessDeterminationLogConfig, (value) => value.toMap()),
      'accessEnforced': accessEnforced,
      'consentHeaderHandling':
          pulumi.Input.mapInputValue<
            ConsentHeaderHandlingResponse,
            Map<String, dynamic>
          >(consentHeaderHandling, (value) => value.toMap()),
      'enforcedAdminConsents': enforcedAdminConsents,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessDeterminationLogConfig: pulumi.decodeObjectInput(
        map['accessDeterminationLogConfig'],
        AccessDeterminationLogConfigResponse.fromMap,
      ),
      accessEnforced: pulumi.decodeInput(
        map['accessEnforced'],
        pulumi.decodeBool,
      ),
      consentHeaderHandling: pulumi.decodeObjectInput(
        map['consentHeaderHandling'],
        ConsentHeaderHandlingResponse.fromMap,
      ),
      enforcedAdminConsents: pulumi.decodeInput(
        map['enforcedAdminConsents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
