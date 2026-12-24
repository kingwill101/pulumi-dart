// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_cws_rego_module_filter.dart';

/// {@template pulumi_index_get_zero_trust_cws_rego_module_get_zero_trust_cws_rego_module_args_doc}
/// Arguments for getZeroTrustCwsRegoModule.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_cws_rego_module_get_zero_trust_cws_rego_module_args_doc}
class const GetZeroTrustCwsRegoModuleArgs({
  /// Cloudflare account ID (32-character hexadecimal string)
  required final pulumi.Input<String> accountId,
  final pulumi.Input<GetZeroTrustCwsRegoModuleFilter?>? filter,

  /// ID of the Rego module to retrieve
  final pulumi.Input<String?>? regoModuleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustCwsRegoModuleFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'regoModuleId': ?regoModuleId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetZeroTrustCwsRegoModuleFilter.fromMap,
      ),
      regoModuleId: pulumi.decodeOptionalInput(
        map['regoModuleId'],
        pulumi.decodeString,
      ),
    );
  }
}
