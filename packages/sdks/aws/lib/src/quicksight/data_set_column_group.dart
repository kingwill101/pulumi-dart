// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_set_column_group_geo_spatial_column_group.dart';

class const DataSetColumnGroup({
  /// Geospatial column group that denotes a hierarchy. See `geoSpatialColumnGroup` Block below.
  final pulumi.Input<DataSetColumnGroupGeoSpatialColumnGroup?>?
  geoSpatialColumnGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'geoSpatialColumnGroup':
          ?pulumi.Input.mapOptionalInputValue<
            DataSetColumnGroupGeoSpatialColumnGroup,
            Map<String, dynamic>
          >(geoSpatialColumnGroup, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      geoSpatialColumnGroup: pulumi.decodeOptionalObjectInput(
        map['geoSpatialColumnGroup'],
        DataSetColumnGroupGeoSpatialColumnGroup.fromMap,
      ),
    );
  }
}
