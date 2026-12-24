// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_repository_credential_response.dart';

/// IoT edge agent details is optional, this will be used for download system Agent module while bootstrapping IoT Role if specified.
class const IoTEdgeAgentInfoResponse({
  /// Name of the IoT edge agent image.
  required final pulumi.Input<String> imageName,

  /// Image repository details.
  final pulumi.Input<ImageRepositoryCredentialResponse?>? imageRepository,

  /// Image Tag.
  required final pulumi.Input<String> tag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageName': imageName,
      'imageRepository':
          ?pulumi.Input.mapOptionalInputValue<
            ImageRepositoryCredentialResponse,
            Map<String, dynamic>
          >(imageRepository, (value) => value.toMap()),
      'tag': tag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageName: pulumi.decodeInput(map['imageName'], pulumi.decodeString),
      imageRepository: pulumi.decodeOptionalObjectInput(
        map['imageRepository'],
        ImageRepositoryCredentialResponse.fromMap,
      ),
      tag: pulumi.decodeInput(map['tag'], pulumi.decodeString),
    );
  }
}
