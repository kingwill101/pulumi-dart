// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_definition.dart';

/// Input properties used for looking up and filtering Policy resources.
class const PolicyState({
  /// Date the policy was created.
  final pulumi.Input<String?>? createdDate,

  /// Definition of the policy. See Definition below.
  final pulumi.Input<PolicyDefinition?>? definition,

  /// Policy ID of the policy.
  final pulumi.Input<String?>? policyId,

  /// Policy Store ID of the policy store.
  final pulumi.Input<String?>? policyStoreId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdDate': ?createdDate,
      'definition':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyDefinition,
            Map<String, dynamic>
          >(definition, (value) => value.toMap()),
      'policyId': ?policyId,
      'policyStoreId': ?policyStoreId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdDate: pulumi.decodeOptionalInput(
        map['createdDate'],
        pulumi.decodeString,
      ),
      definition: pulumi.decodeOptionalObjectInput(
        map['definition'],
        PolicyDefinition.fromMap,
      ),
      policyId: pulumi.decodeOptionalInput(
        map['policyId'],
        pulumi.decodeString,
      ),
      policyStoreId: pulumi.decodeOptionalInput(
        map['policyStoreId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
