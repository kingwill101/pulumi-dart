// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitor_environment_property_environment_info.dart';

class const MonitorEnvironmentProperty({
  /// Information about the Dynatrace environment. An `environmentInfo` block as defined below.
  required final pulumi.Input<List<MonitorEnvironmentPropertyEnvironmentInfo>>
  environmentInfos,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentInfos':
          pulumi.Input.mapInputValue<
            List<MonitorEnvironmentPropertyEnvironmentInfo>,
            List<Map<String, dynamic>>
          >(
            environmentInfos,
            (value) =>
                pulumi.Input.encodeList<
                  MonitorEnvironmentPropertyEnvironmentInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentInfos: pulumi.decodeInput(
        map['environmentInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          MonitorEnvironmentPropertyEnvironmentInfo.fromMap,
        ),
      ),
    );
  }
}
