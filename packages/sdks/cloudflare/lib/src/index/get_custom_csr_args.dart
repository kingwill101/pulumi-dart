// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_custom_csr_get_custom_csr_args_doc}
/// Arguments for getCustomCsr.
/// {@endtemplate}
/// {@macro pulumi_index_get_custom_csr_get_custom_csr_args_doc}
class const GetCustomCsrArgs({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,

  /// Custom CSR identifier tag.
  final pulumi.Input<String?>? customCsrId,
  final pulumi.Input<Map<String, dynamic>?>? filter,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'customCsrId': ?customCsrId,
      'filter': ?filter,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      customCsrId: pulumi.decodeOptionalInput(
        map['customCsrId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalInput(
        map['filter'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
