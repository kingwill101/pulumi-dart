// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'blue_green_info_response.dart';

/// UpdateInfo contains resource (instance groups, etc), status and other intermediate information relevant to a node pool upgrade.
class const UpdateInfoResponse({
  /// Information of a blue-green upgrade.
  required final pulumi.Input<BlueGreenInfoResponse> blueGreenInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blueGreenInfo':
          pulumi.Input.mapInputValue<
            BlueGreenInfoResponse,
            Map<String, dynamic>
          >(blueGreenInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blueGreenInfo: pulumi.decodeObjectInput(
        map['blueGreenInfo'],
        BlueGreenInfoResponse.fromMap,
      ),
    );
  }
}
