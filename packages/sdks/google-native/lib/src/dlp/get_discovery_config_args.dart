// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dlp_v2_get_discovery_config_args_doc}
/// Arguments for getDiscoveryConfig.
/// {@endtemplate}
/// {@macro pulumi_dlp_v2_get_discovery_config_args_doc}
class const GetDiscoveryConfigArgs({
  required final pulumi.Input<String> discoveryConfigId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'discoveryConfigId': discoveryConfigId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discoveryConfigId: pulumi.decodeInput(
        map['discoveryConfigId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
