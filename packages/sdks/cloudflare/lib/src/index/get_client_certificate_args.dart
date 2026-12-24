// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_client_certificate_filter.dart';

/// {@template pulumi_index_get_client_certificate_get_client_certificate_args_doc}
/// Arguments for getClientCertificate.
/// {@endtemplate}
/// {@macro pulumi_index_get_client_certificate_get_client_certificate_args_doc}
class const GetClientCertificateArgs({
  /// Client Certificate Tag
  final pulumi.Input<String?>? clientCertificateId,
  final pulumi.Input<GetClientCertificateFilter?>? filter,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientCertificateId': ?clientCertificateId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetClientCertificateFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientCertificateId: pulumi.decodeOptionalInput(
        map['clientCertificateId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetClientCertificateFilter.fromMap,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
