// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the custom settings for the virtual machine.
class const CustomProfileResponse({
  /// Path for metadata configuration.
  final pulumi.Input<String?>? metadataConfigurationPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadataConfigurationPath': ?metadataConfigurationPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadataConfigurationPath: pulumi.decodeOptionalInput(
        map['metadataConfigurationPath'],
        pulumi.decodeString,
      ),
    );
  }
}
