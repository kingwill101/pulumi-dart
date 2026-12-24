// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_application_configuration_application_code_configuration_code_content_s3_content_location.dart';

class const ApplicationApplicationConfigurationApplicationCodeConfigurationCodeContent({
  /// Information about the Amazon S3 bucket containing the application code. See `s3ContentLocation` Block below.
  final pulumi.Input<
    ApplicationApplicationConfigurationApplicationCodeConfigurationCodeContentS3ContentLocation?
  >?
  s3ContentLocation,

  /// Text-format code for the application.
  final pulumi.Input<String?>? textContent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3ContentLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationApplicationConfigurationApplicationCodeConfigurationCodeContentS3ContentLocation,
            Map<String, dynamic>
          >(s3ContentLocation, (value) => value.toMap()),
      'textContent': ?textContent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3ContentLocation: pulumi.decodeOptionalObjectInput(
        map['s3ContentLocation'],
        ApplicationApplicationConfigurationApplicationCodeConfigurationCodeContentS3ContentLocation
            .fromMap,
      ),
      textContent: pulumi.decodeOptionalInput(
        map['textContent'],
        pulumi.decodeString,
      ),
    );
  }
}
