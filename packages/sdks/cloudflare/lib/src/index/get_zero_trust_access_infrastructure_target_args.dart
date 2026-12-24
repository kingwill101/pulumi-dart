// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_infrastructure_target_filter.dart';

/// {@template pulumi_index_get_zero_trust_access_infrastructure_target_get_zero_trust_access_infrastructure_target_args_doc}
/// Arguments for getZeroTrustAccessInfrastructureTarget.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_access_infrastructure_target_get_zero_trust_access_infrastructure_target_args_doc}
class const GetZeroTrustAccessInfrastructureTargetArgs({
  /// Account identifier
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetZeroTrustAccessInfrastructureTargetFilter?>? filter,

  /// Target identifier
  final pulumi.Input<String?>? targetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustAccessInfrastructureTargetFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'targetId': ?targetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetZeroTrustAccessInfrastructureTargetFilter.fromMap,
      ),
      targetId: pulumi.decodeOptionalInput(
        map['targetId'],
        pulumi.decodeString,
      ),
    );
  }
}
