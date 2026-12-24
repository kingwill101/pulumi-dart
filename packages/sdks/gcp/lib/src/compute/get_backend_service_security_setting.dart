// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_backend_service_security_setting_aws_v4_authentication.dart';

class const GetBackendServiceSecuritySetting({
  /// The configuration needed to generate a signature for access to private storage buckets that support AWS's Signature Version 4 for authentication.
  /// Allowed only for INTERNET_IP_PORT and INTERNET_FQDN_PORT NEG backends.
  required final pulumi.Input<
    List<GetBackendServiceSecuritySettingAwsV4Authentication>
  >
  awsV4Authentications,

  /// ClientTlsPolicy is a resource that specifies how a client should authenticate
  /// connections to backends of a service. This resource itself does not affect
  /// configuration unless it is attached to a backend service resource.
  required final pulumi.Input<String> clientTlsPolicy,

  /// A list of alternate names to verify the subject identity in the certificate.
  /// If specified, the client will verify that the server certificate's subject
  /// alt name matches one of the specified values.
  required final pulumi.Input<List<String>> subjectAltNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsV4Authentications':
          pulumi.Input.mapInputValue<
            List<GetBackendServiceSecuritySettingAwsV4Authentication>,
            List<Map<String, dynamic>>
          >(
            awsV4Authentications,
            (value) =>
                pulumi.Input.encodeList<
                  GetBackendServiceSecuritySettingAwsV4Authentication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clientTlsPolicy': clientTlsPolicy,
      'subjectAltNames': subjectAltNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsV4Authentications: pulumi.decodeInput(
        map['awsV4Authentications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackendServiceSecuritySettingAwsV4Authentication.fromMap,
        ),
      ),
      clientTlsPolicy: pulumi.decodeInput(
        map['clientTlsPolicy'],
        pulumi.decodeString,
      ),
      subjectAltNames: pulumi.decodeInput(
        map['subjectAltNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
