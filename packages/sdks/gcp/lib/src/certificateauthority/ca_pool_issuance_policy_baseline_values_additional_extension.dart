// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ca_pool_issuance_policy_baseline_values_additional_extension_object_id.dart';

class const CaPoolIssuancePolicyBaselineValuesAdditionalExtension({
  /// Indicates whether or not this extension is critical (i.e., if the client does not know how to
  /// handle this extension, the client should consider this to be an error).
  required final pulumi.Input<bool> critical,

  /// Describes values that are relevant in a CA certificate.
  /// Structure is documented below.
  required final pulumi.Input<
    CaPoolIssuancePolicyBaselineValuesAdditionalExtensionObjectId
  >
  objectId,

  /// The value of this X.509 extension. A base64-encoded string.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'critical': critical,
      'objectId':
          pulumi.Input.mapInputValue<
            CaPoolIssuancePolicyBaselineValuesAdditionalExtensionObjectId,
            Map<String, dynamic>
          >(objectId, (value) => value.toMap()),
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      critical: pulumi.decodeInput(map['critical'], pulumi.decodeBool),
      objectId: pulumi.decodeObjectInput(
        map['objectId'],
        CaPoolIssuancePolicyBaselineValuesAdditionalExtensionObjectId.fromMap,
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
