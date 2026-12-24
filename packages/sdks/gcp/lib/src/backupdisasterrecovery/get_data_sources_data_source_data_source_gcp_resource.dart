// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_sources_data_source_data_source_gcp_resource_compute_instance_data_source_property.dart';

class const GetDataSourcesDataSourceDataSourceGcpResource({
  /// ComputeInstanceDataSourceProperties has a subset of Compute Instance properties that are useful at the Datasource level.
  required final pulumi.Input<
    List<
      GetDataSourcesDataSourceDataSourceGcpResourceComputeInstanceDataSourceProperty
    >
  >
  computeInstanceDataSourceProperties,

  /// The full name of the GCP resource.
  required final pulumi.Input<String> gcpResourcename,

  /// The location in which the Data Source belongs.
  required final pulumi.Input<String> location,

  /// The type of the GCP resource.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeInstanceDataSourceProperties':
          pulumi.Input.mapInputValue<
            List<
              GetDataSourcesDataSourceDataSourceGcpResourceComputeInstanceDataSourceProperty
            >,
            List<Map<String, dynamic>>
          >(
            computeInstanceDataSourceProperties,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSourcesDataSourceDataSourceGcpResourceComputeInstanceDataSourceProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'gcpResourcename': gcpResourcename,
      'location': location,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeInstanceDataSourceProperties: pulumi.decodeInput(
        map['computeInstanceDataSourceProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSourcesDataSourceDataSourceGcpResourceComputeInstanceDataSourceProperty
              .fromMap,
        ),
      ),
      gcpResourcename: pulumi.decodeInput(
        map['gcpResourcename'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
