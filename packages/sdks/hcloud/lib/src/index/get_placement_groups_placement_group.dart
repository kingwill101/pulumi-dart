// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPlacementGroupsPlacementGroup({
  required final pulumi.Input<int> id,
  required final pulumi.Input<Map<String, String>> labels,
  required final pulumi.Input<String> name,
  required final pulumi.Input<List<int>> servers,
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'labels': labels,
      'name': name,
      'servers': servers,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      servers: pulumi.decodeInput(
        map['servers'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
