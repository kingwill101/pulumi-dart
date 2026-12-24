// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_ssl_certificate_type_compute_v1.dart';
import 'ssl_certificate_managed_ssl_certificate_compute_v1.dart';
import 'ssl_certificate_self_managed_ssl_certificate_compute_v1.dart';

/// {@template pulumi_compute_v1_region_ssl_certificate_compute_v1_args_doc}
/// The set of arguments for RegionSslCertificate.
/// {@endtemplate}
/// {@macro pulumi_compute_v1_region_ssl_certificate_compute_v1_args_doc}
class const RegionSslCertificateComputeV1Args({
  /// A value read into memory from a certificate file. The certificate file must be in PEM format. The certificate chain must be no greater than 5 certs long. The chain must include at least one intermediate cert.
  final pulumi.Input<String?>? certificate,

  /// An optional description of this resource. Provide this property when you create the resource.
  final pulumi.Input<String?>? description,

  /// Configuration and status of a managed SSL certificate.
  final pulumi.Input<SslCertificateManagedSslCertificateComputeV1?>? managed,

  /// Name of the resource. Provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final pulumi.Input<String?>? name,

  /// A value read into memory from a write-only private key file. The private key file must be in PEM format. For security, only insert requests include this field.
  final pulumi.Input<String?>? privateKey,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> region,

  /// An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported ( 00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// Configuration and status of a self-managed SSL certificate.
  final pulumi.Input<SslCertificateSelfManagedSslCertificateComputeV1?>?
  selfManaged,

  /// (Optional) Specifies the type of SSL certificate, either "SELF_MANAGED" or "MANAGED". If not specified, the certificate is self-managed and the fields certificate and private_key are used.
  final pulumi.Input<RegionSslCertificateTypeComputeV1?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': ?certificate,
      'description': ?description,
      'managed':
          ?pulumi.Input.mapOptionalInputValue<
            SslCertificateManagedSslCertificateComputeV1,
            Map<String, dynamic>
          >(managed, (value) => value.toMap()),
      'name': ?name,
      'privateKey': ?privateKey,
      'project': ?project,
      'region': region,
      'requestId': ?requestId,
      'selfManaged':
          ?pulumi.Input.mapOptionalInputValue<
            SslCertificateSelfManagedSslCertificateComputeV1,
            Map<String, dynamic>
          >(selfManaged, (value) => value.toMap()),
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            RegionSslCertificateTypeComputeV1,
            String
          >(type, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      managed: pulumi.decodeOptionalObjectInput(
        map['managed'],
        SslCertificateManagedSslCertificateComputeV1.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      selfManaged: pulumi.decodeOptionalObjectInput(
        map['selfManaged'],
        SslCertificateSelfManagedSslCertificateComputeV1.fromMap,
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        RegionSslCertificateTypeComputeV1.fromValue,
      ),
    );
  }
}
