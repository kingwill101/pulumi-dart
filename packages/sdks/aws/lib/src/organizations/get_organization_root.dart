// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_organization_root_policy_type.dart';

class const GetOrganizationRoot({
  /// ARN of the root.
  required final pulumi.Input<String> arn,

  /// Identifier of the root.
  required final pulumi.Input<String> id,

  /// Name of the root.
  required final pulumi.Input<String> name,

  /// List of policy types enabled for this root. All elements have these attributes:
  required final pulumi.Input<List<GetOrganizationRootPolicyType>> policyTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'id': id,
      'name': name,
      'policyTypes':
          pulumi.Input.mapInputValue<
            List<GetOrganizationRootPolicyType>,
            List<Map<String, dynamic>>
          >(
            policyTypes,
            (value) =>
                pulumi.Input.encodeList<
                  GetOrganizationRootPolicyType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      policyTypes: pulumi.decodeInput(
        map['policyTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOrganizationRootPolicyType.fromMap,
        ),
      ),
    );
  }
}
