// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDataSetColumnGroupGeoSpatialColumnGroup({
  required final pulumi.Input<List<String>> columns,
  required final pulumi.Input<String> countryCode,
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns': columns,
      'countryCode': countryCode,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeInput(
        map['columns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      countryCode: pulumi.decodeInput(map['countryCode'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
