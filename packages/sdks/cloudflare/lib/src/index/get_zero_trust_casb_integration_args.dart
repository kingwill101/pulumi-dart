// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_casb_integration_filter.dart';

/// {@template pulumi_index_get_zero_trust_casb_integration_get_zero_trust_casb_integration_args_doc}
/// Arguments for getZeroTrustCasbIntegration.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_casb_integration_get_zero_trust_casb_integration_args_doc}
class const GetZeroTrustCasbIntegrationArgs({
  required final pulumi.Input<String> accountId,
  final pulumi.Input<GetZeroTrustCasbIntegrationFilter?>? filter,

  /// Integration ID to look up. Exactly one of `id` or `filter` must be configured.
  final pulumi.Input<String?>? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustCasbIntegrationFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'id': ?id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetZeroTrustCasbIntegrationFilter.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
    );
  }
}
