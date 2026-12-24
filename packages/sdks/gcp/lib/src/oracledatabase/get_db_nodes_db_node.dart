// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_db_nodes_db_node_property.dart';

class const GetDbNodesDbNode({
  /// The dbnode name
  required final pulumi.Input<String> name,
  required final pulumi.Input<List<GetDbNodesDbNodeProperty>> properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'properties':
          pulumi.Input.mapInputValue<
            List<GetDbNodesDbNodeProperty>,
            List<Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeList<
                  GetDbNodesDbNodeProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeInput(
        map['properties'],
        (value) =>
            pulumi.decodeObjectList(value, GetDbNodesDbNodeProperty.fromMap),
      ),
    );
  }
}
