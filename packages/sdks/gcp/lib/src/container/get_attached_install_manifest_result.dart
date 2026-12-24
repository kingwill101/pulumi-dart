// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAttachedInstallManifest.
class const GetAttachedInstallManifestResult({
  final String? clusterId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,

  /// A string with the YAML manifest that needs to be applied to the cluster.
  final String? manifest,
  final String? platformVersion,
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': ?clusterId,
      'id': ?id,
      'location': ?location,
      'manifest': ?manifest,
      'platformVersion': ?platformVersion,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeOptional(map['clusterId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      manifest: pulumi.decodeOptional(map['manifest'], pulumi.decodeString),
      platformVersion: pulumi.decodeOptional(
        map['platformVersion'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
