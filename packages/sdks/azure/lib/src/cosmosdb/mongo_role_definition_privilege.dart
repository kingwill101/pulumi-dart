// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mongo_role_definition_privilege_resource.dart';

class const MongoRoleDefinitionPrivilege({
  /// A list of actions that are allowed.
  required final pulumi.Input<List<String>> actions,

  /// A `resource` block as defined below.
  required final pulumi.Input<MongoRoleDefinitionPrivilegeResource> resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': actions,
      'resource':
          pulumi.Input.mapInputValue<
            MongoRoleDefinitionPrivilegeResource,
            Map<String, dynamic>
          >(resource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resource: pulumi.decodeObjectInput(
        map['resource'],
        MongoRoleDefinitionPrivilegeResource.fromMap,
      ),
    );
  }
}
