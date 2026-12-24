// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_set_column_group_geo_spatial_column_group.dart';

class const GetDataSetColumnGroup({
  required final pulumi.Input<List<GetDataSetColumnGroupGeoSpatialColumnGroup>>
  geoSpatialColumnGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'geoSpatialColumnGroups':
          pulumi.Input.mapInputValue<
            List<GetDataSetColumnGroupGeoSpatialColumnGroup>,
            List<Map<String, dynamic>>
          >(
            geoSpatialColumnGroups,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSetColumnGroupGeoSpatialColumnGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      geoSpatialColumnGroups: pulumi.decodeInput(
        map['geoSpatialColumnGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSetColumnGroupGeoSpatialColumnGroup.fromMap,
        ),
      ),
    );
  }
}
