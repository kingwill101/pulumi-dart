// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ca_options_response.dart';
import 'key_usage_response.dart';
import 'name_constraints_response.dart';
import 'object_id_response.dart';
import 'x509_extension_response.dart';

/// An X509Parameters is used to describe certain fields of an X.509 certificate, such as the key usage fields, fields specific to CA certificates, certificate policy extensions and custom extensions.
class const X509ParametersResponse({
  /// Optional. Describes custom X.509 extensions.
  required final pulumi.Input<List<X509ExtensionResponse>> additionalExtensions,

  /// Optional. Describes Online Certificate Status Protocol (OCSP) endpoint addresses that appear in the "Authority Information Access" extension in the certificate.
  required final pulumi.Input<List<String>> aiaOcspServers,

  /// Optional. Describes options in this X509Parameters that are relevant in a CA certificate.
  required final pulumi.Input<CaOptionsResponse> caOptions,

  /// Optional. Indicates the intended use for keys that correspond to a certificate.
  required final pulumi.Input<KeyUsageResponse> keyUsage,

  /// Optional. Describes the X.509 name constraints extension.
  required final pulumi.Input<NameConstraintsResponse> nameConstraints,

  /// Optional. Describes the X.509 certificate policy object identifiers, per https://tools.ietf.org/html/rfc5280#section-4.2.1.4.
  required final pulumi.Input<List<ObjectIdResponse>> policyIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalExtensions':
          pulumi.Input.mapInputValue<
            List<X509ExtensionResponse>,
            List<Map<String, dynamic>>
          >(
            additionalExtensions,
            (value) =>
                pulumi.Input.encodeList<
                  X509ExtensionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'aiaOcspServers': aiaOcspServers,
      'caOptions':
          pulumi.Input.mapInputValue<CaOptionsResponse, Map<String, dynamic>>(
            caOptions,
            (value) => value.toMap(),
          ),
      'keyUsage':
          pulumi.Input.mapInputValue<KeyUsageResponse, Map<String, dynamic>>(
            keyUsage,
            (value) => value.toMap(),
          ),
      'nameConstraints':
          pulumi.Input.mapInputValue<
            NameConstraintsResponse,
            Map<String, dynamic>
          >(nameConstraints, (value) => value.toMap()),
      'policyIds':
          pulumi.Input.mapInputValue<
            List<ObjectIdResponse>,
            List<Map<String, dynamic>>
          >(
            policyIds,
            (value) =>
                pulumi.Input.encodeList<ObjectIdResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalExtensions: pulumi.decodeInput(
        map['additionalExtensions'],
        (value) =>
            pulumi.decodeObjectList(value, X509ExtensionResponse.fromMap),
      ),
      aiaOcspServers: pulumi.decodeInput(
        map['aiaOcspServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      caOptions: pulumi.decodeObjectInput(
        map['caOptions'],
        CaOptionsResponse.fromMap,
      ),
      keyUsage: pulumi.decodeObjectInput(
        map['keyUsage'],
        KeyUsageResponse.fromMap,
      ),
      nameConstraints: pulumi.decodeObjectInput(
        map['nameConstraints'],
        NameConstraintsResponse.fromMap,
      ),
      policyIds: pulumi.decodeInput(
        map['policyIds'],
        (value) => pulumi.decodeObjectList(value, ObjectIdResponse.fromMap),
      ),
    );
  }
}
