// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_root_policy_type.dart';

class const OrganizationRoot({
  /// ARN of the root.
  final pulumi.Input<String?>? arn,

  /// Identifier of the root.
  final pulumi.Input<String?>? id,

  /// Name of the root.
  final pulumi.Input<String?>? name,

  /// List of policy types enabled for this root. All elements have these attributes:
  final pulumi.Input<List<OrganizationRootPolicyType>?>? policyTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'id': ?id,
      'name': ?name,
      'policyTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<OrganizationRootPolicyType>,
            List<Map<String, dynamic>>
          >(
            policyTypes,
            (value) =>
                pulumi.Input.encodeList<
                  OrganizationRootPolicyType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyTypes: pulumi.decodeOptionalInput(
        map['policyTypes'],
        (value) =>
            pulumi.decodeObjectList(value, OrganizationRootPolicyType.fromMap),
      ),
    );
  }
}
