// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_repository_pubsub_config.dart';

/// Result data returned by getRepository.
class const GetRepositoryResult({
  final bool? createIgnoreAlreadyExists,
  final String? deletionPolicy,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? project,
  final List<GetRepositoryPubsubConfig>? pubsubConfigs,
  final int? size,
  final String? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createIgnoreAlreadyExists': ?createIgnoreAlreadyExists,
      'deletionPolicy': ?deletionPolicy,
      'id': ?id,
      'name': ?name,
      'project': ?project,
      'pubsubConfigs': ?switch (pubsubConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRepositoryPubsubConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'size': ?size,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createIgnoreAlreadyExists: pulumi.decodeOptional(
        map['createIgnoreAlreadyExists'],
        pulumi.decodeBool,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pubsubConfigs: pulumi.decodeOptional(
        map['pubsubConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetRepositoryPubsubConfig.fromMap),
      ),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeInt),
      url: pulumi.decodeOptional(map['url'], pulumi.decodeString),
    );
  }
}
