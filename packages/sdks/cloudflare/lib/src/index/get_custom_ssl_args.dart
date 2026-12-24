// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_custom_ssl_filter.dart';

/// {@template pulumi_index_get_custom_ssl_get_custom_ssl_args_doc}
/// Arguments for getCustomSsl.
/// {@endtemplate}
/// {@macro pulumi_index_get_custom_ssl_get_custom_ssl_args_doc}
class const GetCustomSslArgs({
  /// Custom certificate identifier tag.
  final pulumi.Input<String?>? customCertificateId,
  final pulumi.Input<GetCustomSslFilter?>? filter,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customCertificateId': ?customCertificateId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetCustomSslFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customCertificateId: pulumi.decodeOptionalInput(
        map['customCertificateId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetCustomSslFilter.fromMap,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
