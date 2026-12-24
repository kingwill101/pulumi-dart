// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_set_refresh_properties_refresh_configuration_incremental_refresh.dart';

class const DataSetRefreshPropertiesRefreshConfiguration({
  /// Incremental refresh for the data set. See `incrementalRefresh` Block below.
  required final pulumi.Input<
    DataSetRefreshPropertiesRefreshConfigurationIncrementalRefresh
  >
  incrementalRefresh,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'incrementalRefresh':
          pulumi.Input.mapInputValue<
            DataSetRefreshPropertiesRefreshConfigurationIncrementalRefresh,
            Map<String, dynamic>
          >(incrementalRefresh, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      incrementalRefresh: pulumi.decodeObjectInput(
        map['incrementalRefresh'],
        DataSetRefreshPropertiesRefreshConfigurationIncrementalRefresh.fromMap,
      ),
    );
  }
}
