// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_cws_tenant_structure_filter.dart';

/// {@template pulumi_index_get_zero_trust_cws_tenant_structure_get_zero_trust_cws_tenant_structure_args_doc}
/// Arguments for getZeroTrustCwsTenantStructure.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_cws_tenant_structure_get_zero_trust_cws_tenant_structure_args_doc}
class const GetZeroTrustCwsTenantStructureArgs({
  /// Cloudflare account ID (32-character hexadecimal string)
  required final pulumi.Input<String> accountId,
  final pulumi.Input<GetZeroTrustCwsTenantStructureFilter?>? filter,

  /// ID of the tenant structure to retrieve
  final pulumi.Input<String?>? structureId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustCwsTenantStructureFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'structureId': ?structureId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetZeroTrustCwsTenantStructureFilter.fromMap,
      ),
      structureId: pulumi.decodeOptionalInput(
        map['structureId'],
        pulumi.decodeString,
      ),
    );
  }
}
