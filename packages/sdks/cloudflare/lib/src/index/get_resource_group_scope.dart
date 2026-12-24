// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_resource_group_scope_object.dart';

class const GetResourceGroupScope({
  /// This is a combination of pre-defined resource name and identifier (like Account ID etc.)
  required final pulumi.Input<String> key,

  /// A list of scope objects for additional context.
  required final pulumi.Input<List<GetResourceGroupScopeObject>> objects,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': key,
      'objects':
          pulumi.Input.mapInputValue<
            List<GetResourceGroupScopeObject>,
            List<Map<String, dynamic>>
          >(
            objects,
            (value) =>
                pulumi.Input.encodeList<
                  GetResourceGroupScopeObject,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      objects: pulumi.decodeInput(
        map['objects'],
        (value) =>
            pulumi.decodeObjectList(value, GetResourceGroupScopeObject.fromMap),
      ),
    );
  }
}
