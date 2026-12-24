// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_processor_settings_connected_home.dart';
import 'stream_processor_settings_face_search.dart';

class const StreamProcessorSettings({
  /// Label detection settings to use on a streaming video. See `connectedHome`.
  final pulumi.Input<StreamProcessorSettingsConnectedHome?>? connectedHome,

  /// Input face recognition parameters for an Amazon Rekognition stream processor. See `faceSearch`.
  final pulumi.Input<StreamProcessorSettingsFaceSearch?>? faceSearch,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectedHome':
          ?pulumi.Input.mapOptionalInputValue<
            StreamProcessorSettingsConnectedHome,
            Map<String, dynamic>
          >(connectedHome, (value) => value.toMap()),
      'faceSearch':
          ?pulumi.Input.mapOptionalInputValue<
            StreamProcessorSettingsFaceSearch,
            Map<String, dynamic>
          >(faceSearch, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectedHome: pulumi.decodeOptionalObjectInput(
        map['connectedHome'],
        StreamProcessorSettingsConnectedHome.fromMap,
      ),
      faceSearch: pulumi.decodeOptionalObjectInput(
        map['faceSearch'],
        StreamProcessorSettingsFaceSearch.fromMap,
      ),
    );
  }
}
