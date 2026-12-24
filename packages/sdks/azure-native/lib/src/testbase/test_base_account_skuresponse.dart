// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'test_base_account_skucapability_response.dart';

/// Describes a Test Base Account SKU.
class const TestBaseAccountSKUResponse({
  /// The capabilities of a SKU.
  required final pulumi.Input<List<TestBaseAccountSKUCapabilityResponse>>
  capabilities,

  /// The locations that the SKU is available.
  final pulumi.Input<List<String>?>? locations,

  /// The name of the SKU. This is typically a letter + number code, such as B0 or S0.
  required final pulumi.Input<String> name,

  /// The type of resource the SKU applies to.
  final pulumi.Input<String?>? resourceType,

  /// The tier of this particular SKU.
  required final pulumi.Input<String> tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capabilities':
          pulumi.Input.mapInputValue<
            List<TestBaseAccountSKUCapabilityResponse>,
            List<Map<String, dynamic>>
          >(
            capabilities,
            (value) =>
                pulumi.Input.encodeList<
                  TestBaseAccountSKUCapabilityResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'locations': ?locations,
      'name': name,
      'resourceType': ?resourceType,
      'tier': tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capabilities: pulumi.decodeInput(
        map['capabilities'],
        (value) => pulumi.decodeObjectList(
          value,
          TestBaseAccountSKUCapabilityResponse.fromMap,
        ),
      ),
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      tier: pulumi.decodeInput(map['tier'], pulumi.decodeString),
    );
  }
}
