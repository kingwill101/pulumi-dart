// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ca_pool_issuance_policy_passthrough_extensions_additional_extension.dart';

class const CaPoolIssuancePolicyPassthroughExtensions({
  /// A set of ObjectIds identifying custom X.509 extensions.
  /// Will be combined with knownExtensions to determine the full set of X.509 extensions.
  /// Structure is documented below.
  final pulumi.Input<
    List<CaPoolIssuancePolicyPassthroughExtensionsAdditionalExtension>?
  >?
  additionalExtensions,

  /// A set of named X.509 extensions. Will be combined with additionalExtensions to determine the full set of X.509 extensions.
  /// Acceptable values are: `BASE_KEY_USAGE`, `EXTENDED_KEY_USAGE`, `CA_OPTIONS`, `POLICY_IDS`, `AIA_OCSP_SERVERS`, `NAME_CONSTRAINTS`.
  final pulumi.Input<List<String>?>? knownExtensions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalExtensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<CaPoolIssuancePolicyPassthroughExtensionsAdditionalExtension>,
            List<Map<String, dynamic>>
          >(
            additionalExtensions,
            (value) =>
                pulumi.Input.encodeList<
                  CaPoolIssuancePolicyPassthroughExtensionsAdditionalExtension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'knownExtensions': ?knownExtensions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalExtensions: pulumi.decodeOptionalInput(
        map['additionalExtensions'],
        (value) => pulumi.decodeObjectList(
          value,
          CaPoolIssuancePolicyPassthroughExtensionsAdditionalExtension.fromMap,
        ),
      ),
      knownExtensions: pulumi.decodeOptionalInput(
        map['knownExtensions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
