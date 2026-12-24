// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mirror_config_response.dart';

/// Result data returned by getRepo.
class const GetRepoResult({
  /// How this repository mirrors a repository managed by another service. Read-only field.
  final MirrorConfigResponse? mirrorConfig,

  /// Resource name of the repository, of the form `projects//repos/`. The repo name may contain slashes. eg, `projects/myproject/repos/name/with/slash`
  final String? name,

  /// How this repository publishes a change in the repository through Cloud Pub/Sub. Keyed by the topic names.
  final Map<String, String>? pubsubConfigs,

  /// The disk usage of the repo, in bytes. Read-only field. Size is only returned by GetRepo.
  final String? size,

  /// URL to clone the repository from Google Cloud Source Repositories. Read-only field.
  final String? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mirrorConfig': ?mirrorConfig?.toMap(),
      'name': ?name,
      'pubsubConfigs': ?pubsubConfigs,
      'size': ?size,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mirrorConfig: pulumi.decodeNullableObject(
        map['mirrorConfig'],
        MirrorConfigResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pubsubConfigs: pulumi.decodeOptional(
        map['pubsubConfigs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeString),
      url: pulumi.decodeOptional(map['url'], pulumi.decodeString),
    );
  }
}
