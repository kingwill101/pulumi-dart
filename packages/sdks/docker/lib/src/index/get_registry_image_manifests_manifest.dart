// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegistryImageManifestsManifest({
  /// The platform architecture supported by the manifest.
  required final pulumi.Input<String> architecture,

  /// The media type of the manifest.
  required final pulumi.Input<String> mediaType,

  /// The operating system supported by the manifest.
  required final pulumi.Input<String> os,

  /// The content digest of the manifest, as stored in the registry.
  required final pulumi.Input<String> sha256Digest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architecture': architecture,
      'mediaType': mediaType,
      'os': os,
      'sha256Digest': sha256Digest,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      architecture: pulumi.decodeInput(
        map['architecture'],
        pulumi.decodeString,
      ),
      mediaType: pulumi.decodeInput(map['mediaType'], pulumi.decodeString),
      os: pulumi.decodeInput(map['os'], pulumi.decodeString),
      sha256Digest: pulumi.decodeInput(
        map['sha256Digest'],
        pulumi.decodeString,
      ),
    );
  }
}
