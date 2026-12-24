// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_casb_finding_type_filter.dart';

/// {@template pulumi_index_get_zero_trust_casb_finding_type_get_zero_trust_casb_finding_type_args_doc}
/// Arguments for getZeroTrustCasbFindingType.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_casb_finding_type_get_zero_trust_casb_finding_type_args_doc}
class const GetZeroTrustCasbFindingTypeArgs({
  required final pulumi.Input<String> accountId,
  final pulumi.Input<GetZeroTrustCasbFindingTypeFilter?>? filter,
  final pulumi.Input<String?>? findingTypeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustCasbFindingTypeFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'findingTypeId': ?findingTypeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetZeroTrustCasbFindingTypeFilter.fromMap,
      ),
      findingTypeId: pulumi.decodeOptionalInput(
        map['findingTypeId'],
        pulumi.decodeString,
      ),
    );
  }
}
