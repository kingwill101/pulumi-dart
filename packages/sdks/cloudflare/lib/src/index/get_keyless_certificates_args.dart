// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_keyless_certificates_get_keyless_certificates_args_doc}
/// Arguments for getKeylessCertificates.
/// {@endtemplate}
/// {@macro pulumi_index_get_keyless_certificates_get_keyless_certificates_args_doc}
class const GetKeylessCertificatesArgs({
  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxItems': ?maxItems, 'zoneId': ?zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
