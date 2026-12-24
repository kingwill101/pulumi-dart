// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_cws_workload_find_one_by.dart';

/// {@template pulumi_index_get_zero_trust_cws_workload_get_zero_trust_cws_workload_args_doc}
/// Arguments for getZeroTrustCwsWorkload.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_cws_workload_get_zero_trust_cws_workload_args_doc}
class const GetZeroTrustCwsWorkloadArgs({
  /// Cloudflare account ID (32-character hexadecimal string)
  required final pulumi.Input<String> accountId,
  final pulumi.Input<GetZeroTrustCwsWorkloadFindOneBy?>? findOneBy,

  /// ID of the workload to retrieve
  final pulumi.Input<String?>? workloadId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'findOneBy':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustCwsWorkloadFindOneBy,
            Map<String, dynamic>
          >(findOneBy, (value) => value.toMap()),
      'workloadId': ?workloadId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      findOneBy: pulumi.decodeOptionalObjectInput(
        map['findOneBy'],
        GetZeroTrustCwsWorkloadFindOneBy.fromMap,
      ),
      workloadId: pulumi.decodeOptionalInput(
        map['workloadId'],
        pulumi.decodeString,
      ),
    );
  }
}
