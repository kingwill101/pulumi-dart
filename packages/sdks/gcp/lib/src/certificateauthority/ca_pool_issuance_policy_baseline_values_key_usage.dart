// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ca_pool_issuance_policy_baseline_values_key_usage_base_key_usage.dart';
import 'ca_pool_issuance_policy_baseline_values_key_usage_extended_key_usage.dart';
import 'ca_pool_issuance_policy_baseline_values_key_usage_unknown_extended_key_usage.dart';

class const CaPoolIssuancePolicyBaselineValuesKeyUsage({
  /// Describes high-level ways in which a key may be used.
  /// Structure is documented below.
  required final pulumi.Input<
    CaPoolIssuancePolicyBaselineValuesKeyUsageBaseKeyUsage
  >
  baseKeyUsage,

  /// Describes high-level ways in which a key may be used.
  /// Structure is documented below.
  required final pulumi.Input<
    CaPoolIssuancePolicyBaselineValuesKeyUsageExtendedKeyUsage
  >
  extendedKeyUsage,

  /// An ObjectId specifies an object identifier (OID). These provide context and describe types in ASN.1 messages.
  /// Structure is documented below.
  final pulumi.Input<
    List<CaPoolIssuancePolicyBaselineValuesKeyUsageUnknownExtendedKeyUsage>?
  >?
  unknownExtendedKeyUsages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseKeyUsage':
          pulumi.Input.mapInputValue<
            CaPoolIssuancePolicyBaselineValuesKeyUsageBaseKeyUsage,
            Map<String, dynamic>
          >(baseKeyUsage, (value) => value.toMap()),
      'extendedKeyUsage':
          pulumi.Input.mapInputValue<
            CaPoolIssuancePolicyBaselineValuesKeyUsageExtendedKeyUsage,
            Map<String, dynamic>
          >(extendedKeyUsage, (value) => value.toMap()),
      'unknownExtendedKeyUsages':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              CaPoolIssuancePolicyBaselineValuesKeyUsageUnknownExtendedKeyUsage
            >,
            List<Map<String, dynamic>>
          >(
            unknownExtendedKeyUsages,
            (value) =>
                pulumi.Input.encodeList<
                  CaPoolIssuancePolicyBaselineValuesKeyUsageUnknownExtendedKeyUsage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseKeyUsage: pulumi.decodeObjectInput(
        map['baseKeyUsage'],
        CaPoolIssuancePolicyBaselineValuesKeyUsageBaseKeyUsage.fromMap,
      ),
      extendedKeyUsage: pulumi.decodeObjectInput(
        map['extendedKeyUsage'],
        CaPoolIssuancePolicyBaselineValuesKeyUsageExtendedKeyUsage.fromMap,
      ),
      unknownExtendedKeyUsages: pulumi.decodeOptionalInput(
        map['unknownExtendedKeyUsages'],
        (value) => pulumi.decodeObjectList(
          value,
          CaPoolIssuancePolicyBaselineValuesKeyUsageUnknownExtendedKeyUsage
              .fromMap,
        ),
      ),
    );
  }
}
