// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridnetwork_list_artifact_manifest_credential_args_doc}
/// Arguments for listArtifactManifestCredential.
/// {@endtemplate}
/// {@macro pulumi_hybridnetwork_list_artifact_manifest_credential_args_doc}
class const ListArtifactManifestCredentialArgs({
  /// The name of the artifact manifest.
  required final pulumi.Input<String> artifactManifestName,

  /// The name of the artifact store.
  required final pulumi.Input<String> artifactStoreName,

  /// The name of the publisher.
  required final pulumi.Input<String> publisherName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactManifestName': artifactManifestName,
      'artifactStoreName': artifactStoreName,
      'publisherName': publisherName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactManifestName: pulumi.decodeInput(
        map['artifactManifestName'],
        pulumi.decodeString,
      ),
      artifactStoreName: pulumi.decodeInput(
        map['artifactStoreName'],
        pulumi.decodeString,
      ),
      publisherName: pulumi.decodeInput(
        map['publisherName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
