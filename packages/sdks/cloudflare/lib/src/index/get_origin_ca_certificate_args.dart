// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_origin_ca_certificate_filter.dart';

/// {@template pulumi_index_get_origin_ca_certificate_get_origin_ca_certificate_args_doc}
/// Arguments for getOriginCaCertificate.
/// {@endtemplate}
/// {@macro pulumi_index_get_origin_ca_certificate_get_origin_ca_certificate_args_doc}
class const GetOriginCaCertificateArgs({
  /// The x509 serial number of the Origin CA certificate.
  final pulumi.Input<String?>? certificateId,
  final pulumi.Input<GetOriginCaCertificateFilter?>? filter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateId': ?certificateId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetOriginCaCertificateFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateId: pulumi.decodeOptionalInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetOriginCaCertificateFilter.fromMap,
      ),
    );
  }
}
