// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'recording_configuration_destination_configuration_s3.dart';

class const RecordingConfigurationDestinationConfiguration({
  /// S3 destination configuration where recorded videos will be stored.
  required final pulumi.Input<RecordingConfigurationDestinationConfigurationS3>
  s3,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3':
          pulumi.Input.mapInputValue<
            RecordingConfigurationDestinationConfigurationS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3: pulumi.decodeObjectInput(
        map['s3'],
        RecordingConfigurationDestinationConfigurationS3.fromMap,
      ),
    );
  }
}
