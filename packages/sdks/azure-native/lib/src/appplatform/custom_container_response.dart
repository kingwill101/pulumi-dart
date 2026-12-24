// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_registry_credential_response.dart';

/// Custom container payload
class const CustomContainerResponse({
  /// Arguments to the entrypoint. The docker image's CMD is used if this is not provided.
  final pulumi.Input<List<String>?>? args,

  /// Entrypoint array. Not executed within a shell. The docker image's ENTRYPOINT is used if this is not provided.
  final pulumi.Input<List<String>?>? command,

  /// Container image of the custom container. This should be in the form of &lt;repository&gt;:&lt;tag&gt; without the server name of the registry
  final pulumi.Input<String?>? containerImage,

  /// Credential of the image registry
  final pulumi.Input<ImageRegistryCredentialResponse?>? imageRegistryCredential,

  /// Language framework of the container image uploaded. Supported values: "springboot", "", null.
  final pulumi.Input<String?>? languageFramework,

  /// The name of the registry that contains the container image
  final pulumi.Input<String?>? server,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': ?args,
      'command': ?command,
      'containerImage': ?containerImage,
      'imageRegistryCredential':
          ?pulumi.Input.mapOptionalInputValue<
            ImageRegistryCredentialResponse,
            Map<String, dynamic>
          >(imageRegistryCredential, (value) => value.toMap()),
      'languageFramework': ?languageFramework,
      'server': ?server,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeOptionalInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      command: pulumi.decodeOptionalInput(
        map['command'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      containerImage: pulumi.decodeOptionalInput(
        map['containerImage'],
        pulumi.decodeString,
      ),
      imageRegistryCredential: pulumi.decodeOptionalObjectInput(
        map['imageRegistryCredential'],
        ImageRegistryCredentialResponse.fromMap,
      ),
      languageFramework: pulumi.decodeOptionalInput(
        map['languageFramework'],
        pulumi.decodeString,
      ),
      server: pulumi.decodeOptionalInput(map['server'], pulumi.decodeString),
    );
  }
}
