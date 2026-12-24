// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_certificate_pack_filter.dart';

/// {@template pulumi_index_get_certificate_pack_get_certificate_pack_args_doc}
/// Arguments for getCertificatePack.
/// {@endtemplate}
/// {@macro pulumi_index_get_certificate_pack_get_certificate_pack_args_doc}
class const GetCertificatePackArgs({
  /// The unique identifier for a certificate_pack.
  final pulumi.Input<String?>? certificatePackId,
  final pulumi.Input<GetCertificatePackFilter?>? filter,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificatePackId': ?certificatePackId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetCertificatePackFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificatePackId: pulumi.decodeOptionalInput(
        map['certificatePackId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetCertificatePackFilter.fromMap,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
