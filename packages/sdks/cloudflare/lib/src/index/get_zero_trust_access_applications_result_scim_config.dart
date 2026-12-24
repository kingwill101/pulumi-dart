// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_applications_result_scim_config_authentication.dart';
import 'get_zero_trust_access_applications_result_scim_config_mapping.dart';

class const GetZeroTrustAccessApplicationsResultScimConfig({
  /// Attributes for configuring HTTP Basic authentication scheme for SCIM provisioning to an application.
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultScimConfigAuthentication
  >
  authentication,

  /// If false, propagates DELETE requests to the target application for SCIM resources. If true, sets 'active' to false on the SCIM resource. Note: Some targets do not support DELETE operations.
  required final pulumi.Input<bool> deactivateOnDelete,

  /// Whether SCIM provisioning is turned on for this application.
  required final pulumi.Input<bool> enabled,

  /// The UID of the IdP to use as the source for SCIM resources to provision to this application.
  required final pulumi.Input<String> idpUid,

  /// A list of mappings to apply to SCIM resources before provisioning them in this application. These can transform or filter the resources to be provisioned.
  required final pulumi.Input<
    List<GetZeroTrustAccessApplicationsResultScimConfigMapping>
  >
  mappings,

  /// The base URI for the application's SCIM-compatible API.
  required final pulumi.Input<String> remoteUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultScimConfigAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'deactivateOnDelete': deactivateOnDelete,
      'enabled': enabled,
      'idpUid': idpUid,
      'mappings':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustAccessApplicationsResultScimConfigMapping>,
            List<Map<String, dynamic>>
          >(
            mappings,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessApplicationsResultScimConfigMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'remoteUri': remoteUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeObjectInput(
        map['authentication'],
        GetZeroTrustAccessApplicationsResultScimConfigAuthentication.fromMap,
      ),
      deactivateOnDelete: pulumi.decodeInput(
        map['deactivateOnDelete'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      idpUid: pulumi.decodeInput(map['idpUid'], pulumi.decodeString),
      mappings: pulumi.decodeInput(
        map['mappings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessApplicationsResultScimConfigMapping.fromMap,
        ),
      ),
      remoteUri: pulumi.decodeInput(map['remoteUri'], pulumi.decodeString),
    );
  }
}
