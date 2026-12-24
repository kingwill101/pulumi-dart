// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'blue_green_info_response_container_v1beta1.dart';

/// UpdateInfo contains resource (instance groups, etc), status and other intermediate information relevant to a node pool upgrade.
class const UpdateInfoResponseContainerV1beta1({
  /// Information of a blue-green upgrade.
  required final pulumi.Input<BlueGreenInfoResponseContainerV1beta1>
  blueGreenInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blueGreenInfo':
          pulumi.Input.mapInputValue<
            BlueGreenInfoResponseContainerV1beta1,
            Map<String, dynamic>
          >(blueGreenInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blueGreenInfo: pulumi.decodeObjectInput(
        map['blueGreenInfo'],
        BlueGreenInfoResponseContainerV1beta1.fromMap,
      ),
    );
  }
}
