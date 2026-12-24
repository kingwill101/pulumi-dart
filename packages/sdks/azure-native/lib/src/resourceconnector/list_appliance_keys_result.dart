// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'appliance_credential_kubeconfig_response.dart';
import 'artifact_profile_response.dart';
import 'sshkeylist_appliance_keys_response.dart';

/// Result data returned by listApplianceKeys.
class const ListApplianceKeysResult({
  /// Map of artifacts that contains a list of ArtifactProfile used to upload artifacts such as logs.
  final Map<String, ArtifactProfileResponse>? artifactProfiles,

  /// The list of appliance kubeconfigs.
  final List<ApplianceCredentialKubeconfigResponse>? kubeconfigs,

  /// Map of Customer User Public, Private SSH Keys and Certificate when available.
  final Map<String, SSHKeylistApplianceKeysResponse>? sshKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactProfiles': ?switch (artifactProfiles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            ArtifactProfileResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'kubeconfigs': ?switch (kubeconfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplianceCredentialKubeconfigResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sshKeys': ?switch (sshKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            SSHKeylistApplianceKeysResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactProfiles: pulumi.decodeOptional(
        map['artifactProfiles'],
        (value) =>
            pulumi.decodeObjectMap(value, ArtifactProfileResponse.fromMap),
      ),
      kubeconfigs: pulumi.decodeOptional(
        map['kubeconfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplianceCredentialKubeconfigResponse.fromMap,
        ),
      ),
      sshKeys: pulumi.decodeOptional(
        map['sshKeys'],
        (value) => pulumi.decodeObjectMap(
          value,
          SSHKeylistApplianceKeysResponse.fromMap,
        ),
      ),
    );
  }
}
