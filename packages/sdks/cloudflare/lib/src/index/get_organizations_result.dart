// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_organizations_result_meta.dart';
import 'get_organizations_result_parent.dart';
import 'get_organizations_result_profile.dart';

class const GetOrganizationsResult({
  required final pulumi.Input<String> createTime,
  required final pulumi.Input<String> id,
  required final pulumi.Input<GetOrganizationsResultMeta> meta,
  required final pulumi.Input<String> name,
  required final pulumi.Input<GetOrganizationsResultParent> parent,
  required final pulumi.Input<GetOrganizationsResultProfile> profile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': createTime,
      'id': id,
      'meta':
          pulumi.Input.mapInputValue<
            GetOrganizationsResultMeta,
            Map<String, dynamic>
          >(meta, (value) => value.toMap()),
      'name': name,
      'parent':
          pulumi.Input.mapInputValue<
            GetOrganizationsResultParent,
            Map<String, dynamic>
          >(parent, (value) => value.toMap()),
      'profile':
          pulumi.Input.mapInputValue<
            GetOrganizationsResultProfile,
            Map<String, dynamic>
          >(profile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      meta: pulumi.decodeObjectInput(
        map['meta'],
        GetOrganizationsResultMeta.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parent: pulumi.decodeObjectInput(
        map['parent'],
        GetOrganizationsResultParent.fromMap,
      ),
      profile: pulumi.decodeObjectInput(
        map['profile'],
        GetOrganizationsResultProfile.fromMap,
      ),
    );
  }
}
