// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workers_script_assets_config.dart';

class const WorkersScriptAssets({
  /// The SHA-256 hash of the asset manifest of files to upload.
  final pulumi.Input<String?>? assetManifestSha256,

  /// Configuration for assets within a Worker.
  final pulumi.Input<WorkersScriptAssetsConfig?>? config,

  /// Path to the directory containing asset files to upload.
  final pulumi.Input<String?>? directory,

  /// Token provided upon successful upload of all files from a registered manifest.
  final pulumi.Input<String?>? jwt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assetManifestSha256': ?assetManifestSha256,
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            WorkersScriptAssetsConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'directory': ?directory,
      'jwt': ?jwt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assetManifestSha256: pulumi.decodeOptionalInput(
        map['assetManifestSha256'],
        pulumi.decodeString,
      ),
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        WorkersScriptAssetsConfig.fromMap,
      ),
      directory: pulumi.decodeOptionalInput(
        map['directory'],
        pulumi.decodeString,
      ),
      jwt: pulumi.decodeOptionalInput(map['jwt'], pulumi.decodeString),
    );
  }
}
