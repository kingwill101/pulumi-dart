// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_monitor_environment_property_environment_info.dart';

class const GetMonitorEnvironmentProperty({
  required final pulumi.Input<
    List<GetMonitorEnvironmentPropertyEnvironmentInfo>
  >
  environmentInfos,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentInfos':
          pulumi.Input.mapInputValue<
            List<GetMonitorEnvironmentPropertyEnvironmentInfo>,
            List<Map<String, dynamic>>
          >(
            environmentInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetMonitorEnvironmentPropertyEnvironmentInfo,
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
          GetMonitorEnvironmentPropertyEnvironmentInfo.fromMap,
        ),
      ),
    );
  }
}
