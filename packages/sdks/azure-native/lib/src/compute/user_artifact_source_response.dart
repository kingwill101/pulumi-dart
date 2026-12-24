// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The source image from which the Image Version is going to be created.
class const UserArtifactSourceResponse({
  /// Optional. The defaultConfigurationLink of the artifact, must be a readable storage page blob.
  final pulumi.Input<String?>? defaultConfigurationLink,

  /// Required. The mediaLink of the artifact, must be a readable storage page blob.
  required final pulumi.Input<String> mediaLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultConfigurationLink': ?defaultConfigurationLink,
      'mediaLink': mediaLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultConfigurationLink: pulumi.decodeOptionalInput(
        map['defaultConfigurationLink'],
        pulumi.decodeString,
      ),
      mediaLink: pulumi.decodeInput(map['mediaLink'], pulumi.decodeString),
    );
  }
}
