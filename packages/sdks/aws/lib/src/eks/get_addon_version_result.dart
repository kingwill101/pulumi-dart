// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAddonVersion.
class const GetAddonVersionResult({
  final String? addonName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? kubernetesVersion,
  final bool? mostRecent,
  final String? region,

  /// Version of the EKS add-on.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addonName': ?addonName,
      'id': ?id,
      'kubernetesVersion': ?kubernetesVersion,
      'mostRecent': ?mostRecent,
      'region': ?region,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addonName: pulumi.decodeOptional(map['addonName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kubernetesVersion: pulumi.decodeOptional(
        map['kubernetesVersion'],
        pulumi.decodeString,
      ),
      mostRecent: pulumi.decodeOptional(map['mostRecent'], pulumi.decodeBool),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
