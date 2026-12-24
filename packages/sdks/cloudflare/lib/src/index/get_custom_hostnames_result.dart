// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_custom_hostnames_result_ownership_verification.dart';
import 'get_custom_hostnames_result_ownership_verification_http.dart';
import 'get_custom_hostnames_result_ssl.dart';

class const GetCustomHostnamesResult({
  /// This is the time the hostname was created.
  required final pulumi.Input<String> createdAt,

  /// Unique key/value metadata for this hostname. These are per-hostname (customer) settings.
  required final pulumi.Input<Map<String, String>> customMetadata,

  /// a valid hostname that’s been added to your DNS zone as an A, AAAA, or CNAME record.
  required final pulumi.Input<String> customOriginServer,

  /// A hostname that will be sent to your custom origin server as SNI for TLS handshake. This can be a valid subdomain of the zone or custom origin server name or the string ':request*host*header:' which will cause the host header in the request to be used as SNI. Not configurable with default/fallback origin server.
  required final pulumi.Input<String> customOriginSni,

  /// The custom hostname that will point to your hostname via CNAME.
  required final pulumi.Input<String> hostname,

  /// Custom hostname identifier tag.
  required final pulumi.Input<String> id,

  /// This is a record which can be placed to activate a hostname.
  required final pulumi.Input<GetCustomHostnamesResultOwnershipVerification>
  ownershipVerification,

  /// This presents the token to be served by the given http url to activate a hostname.
  required final pulumi.Input<GetCustomHostnamesResultOwnershipVerificationHttp>
  ownershipVerificationHttp,
  required final pulumi.Input<GetCustomHostnamesResultSsl> ssl,

  /// Status of the hostname's activation.
  /// Available values: "active", "pending", "active*redeploying", "moved", "pending*deletion", "deleted", "pending*blocked", "pending*migration", "pending*provisioned", "test*pending", "test*active", "test*active*apex", "test*blocked", "testFailed", "provisioned", "blocked".
  required final pulumi.Input<String> status,

  /// These are errors that were encountered while trying to activate a hostname.
  required final pulumi.Input<List<String>> verificationErrors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'customMetadata': customMetadata,
      'customOriginServer': customOriginServer,
      'customOriginSni': customOriginSni,
      'hostname': hostname,
      'id': id,
      'ownershipVerification':
          pulumi.Input.mapInputValue<
            GetCustomHostnamesResultOwnershipVerification,
            Map<String, dynamic>
          >(ownershipVerification, (value) => value.toMap()),
      'ownershipVerificationHttp':
          pulumi.Input.mapInputValue<
            GetCustomHostnamesResultOwnershipVerificationHttp,
            Map<String, dynamic>
          >(ownershipVerificationHttp, (value) => value.toMap()),
      'ssl':
          pulumi.Input.mapInputValue<
            GetCustomHostnamesResultSsl,
            Map<String, dynamic>
          >(ssl, (value) => value.toMap()),
      'status': status,
      'verificationErrors': verificationErrors,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      customMetadata: pulumi.decodeInput(
        map['customMetadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      customOriginServer: pulumi.decodeInput(
        map['customOriginServer'],
        pulumi.decodeString,
      ),
      customOriginSni: pulumi.decodeInput(
        map['customOriginSni'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      ownershipVerification: pulumi.decodeObjectInput(
        map['ownershipVerification'],
        GetCustomHostnamesResultOwnershipVerification.fromMap,
      ),
      ownershipVerificationHttp: pulumi.decodeObjectInput(
        map['ownershipVerificationHttp'],
        GetCustomHostnamesResultOwnershipVerificationHttp.fromMap,
      ),
      ssl: pulumi.decodeObjectInput(
        map['ssl'],
        GetCustomHostnamesResultSsl.fromMap,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      verificationErrors: pulumi.decodeInput(
        map['verificationErrors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
