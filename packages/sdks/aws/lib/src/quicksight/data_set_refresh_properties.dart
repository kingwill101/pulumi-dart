// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_set_refresh_properties_refresh_configuration.dart';

class const DataSetRefreshProperties({
  /// Refresh configuration for the data set. See `refreshConfiguration` Block below.
  required final pulumi.Input<DataSetRefreshPropertiesRefreshConfiguration>
  refreshConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'refreshConfiguration':
          pulumi.Input.mapInputValue<
            DataSetRefreshPropertiesRefreshConfiguration,
            Map<String, dynamic>
          >(refreshConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      refreshConfiguration: pulumi.decodeObjectInput(
        map['refreshConfiguration'],
        DataSetRefreshPropertiesRefreshConfiguration.fromMap,
      ),
    );
  }
}
