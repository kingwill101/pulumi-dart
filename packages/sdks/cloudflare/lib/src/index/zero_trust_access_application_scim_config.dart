// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_application_scim_config_authentication.dart';
import 'zero_trust_access_application_scim_config_mapping.dart';

class const ZeroTrustAccessApplicationScimConfig({
  /// Attributes for configuring HTTP Basic authentication scheme for SCIM provisioning to an application.
  final pulumi.Input<ZeroTrustAccessApplicationScimConfigAuthentication?>?
  authentication,

  /// If false, propagates DELETE requests to the target application for SCIM resources. If true, sets 'active' to false on the SCIM resource. Note: Some targets do not support DELETE operations.
  final pulumi.Input<bool?>? deactivateOnDelete,

  /// Whether SCIM provisioning is turned on for this application.
  final pulumi.Input<bool?>? enabled,

  /// The UID of the IdP to use as the source for SCIM resources to provision to this application.
  required final pulumi.Input<String> idpUid,

  /// A list of mappings to apply to SCIM resources before provisioning them in this application. These can transform or filter the resources to be provisioned.
  final pulumi.Input<List<ZeroTrustAccessApplicationScimConfigMapping>?>?
  mappings,

  /// The base URI for the application's SCIM-compatible API.
  required final pulumi.Input<String> remoteUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationScimConfigAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'deactivateOnDelete': ?deactivateOnDelete,
      'enabled': ?enabled,
      'idpUid': idpUid,
      'mappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustAccessApplicationScimConfigMapping>,
            List<Map<String, dynamic>>
          >(
            mappings,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustAccessApplicationScimConfigMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'remoteUri': remoteUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        ZeroTrustAccessApplicationScimConfigAuthentication.fromMap,
      ),
      deactivateOnDelete: pulumi.decodeOptionalInput(
        map['deactivateOnDelete'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      idpUid: pulumi.decodeInput(map['idpUid'], pulumi.decodeString),
      mappings: pulumi.decodeOptionalInput(
        map['mappings'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustAccessApplicationScimConfigMapping.fromMap,
        ),
      ),
      remoteUri: pulumi.decodeInput(map['remoteUri'], pulumi.decodeString),
    );
  }
}
