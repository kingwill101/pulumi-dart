// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_set_refresh_properties_refresh_configuration_incremental_refresh_lookback_window.dart';

class const DataSetRefreshPropertiesRefreshConfigurationIncrementalRefresh({
  /// Lookback window setup for an incremental refresh configuration. See `lookbackWindow` Block below.
  required final pulumi.Input<
    DataSetRefreshPropertiesRefreshConfigurationIncrementalRefreshLookbackWindow
  >
  lookbackWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lookbackWindow':
          pulumi.Input.mapInputValue<
            DataSetRefreshPropertiesRefreshConfigurationIncrementalRefreshLookbackWindow,
            Map<String, dynamic>
          >(lookbackWindow, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lookbackWindow: pulumi.decodeObjectInput(
        map['lookbackWindow'],
        DataSetRefreshPropertiesRefreshConfigurationIncrementalRefreshLookbackWindow
            .fromMap,
      ),
    );
  }
}
