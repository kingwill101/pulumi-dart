// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AkriConnectorTemplateRuntimeImageConfiguration properties.
class const AkriConnectorTemplateRuntimeImageConfigurationSettingsResponse({
  /// The image name without any registry reference, tag or digest.
  required final pulumi.Input<String> imageName,

  /// The pull policy of the image.
  final pulumi.Input<String?>? imagePullPolicy,

  /// The registry settings for the image. You can omit this field if using the default docker hub repository or using a local image.
  final pulumi.Input<dynamic>? registrySettings,

  /// The number of replicas to be set up.
  final pulumi.Input<int?>? replicas,

  /// Optional image tag or digest. If not specified, the default tag is `latest`.
  final pulumi.Input<dynamic>? tagDigestSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageName': imageName,
      'imagePullPolicy': ?imagePullPolicy,
      'registrySettings': ?registrySettings,
      'replicas': ?replicas,
      'tagDigestSettings': ?tagDigestSettings,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageName: pulumi.decodeInput(map['imageName'], pulumi.decodeString),
      imagePullPolicy: pulumi.decodeOptionalInput(
        map['imagePullPolicy'],
        pulumi.decodeString,
      ),
      registrySettings: pulumi.decodeOptionalInput(
        map['registrySettings'],
        (value) => value,
      ),
      replicas: pulumi.decodeOptionalInput(map['replicas'], pulumi.decodeInt),
      tagDigestSettings: pulumi.decodeOptionalInput(
        map['tagDigestSettings'],
        (value) => value,
      ),
    );
  }
}
