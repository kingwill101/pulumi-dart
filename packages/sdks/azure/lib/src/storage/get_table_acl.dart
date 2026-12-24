// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_table_acl_access_policy.dart';

class const GetTableAcl({
  required final pulumi.Input<List<GetTableAclAccessPolicy>> accessPolicies,

  /// The ID of the Storage Table.
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicies':
          pulumi.Input.mapInputValue<
            List<GetTableAclAccessPolicy>,
            List<Map<String, dynamic>>
          >(
            accessPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetTableAclAccessPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicies: pulumi.decodeInput(
        map['accessPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, GetTableAclAccessPolicy.fromMap),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
    );
  }
}
