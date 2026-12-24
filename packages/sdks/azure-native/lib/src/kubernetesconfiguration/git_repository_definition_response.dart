// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_ref_definition_response.dart';

/// Parameters to reconcile to the GitRepository source kind type.
class GitRepositoryDefinitionResponse {
  /// Base64-encoded HTTPS certificate authority contents used to access git private git repositories over HTTPS
  final pulumi.Input<String?>? httpsCACert;

  /// Plaintext HTTPS username used to access private git repositories over HTTPS
  final pulumi.Input<String?>? httpsUser;

  /// Name of a local secret on the Kubernetes cluster to use as the authentication secret rather than the managed or user-provided configuration secrets.
  final pulumi.Input<String?>? localAuthRef;

  /// The source reference for the GitRepository object.
  final pulumi.Input<RepositoryRefDefinitionResponse?>? repositoryRef;

  /// Base64-encoded known_hosts value containing public SSH keys required to access private git repositories over SSH
  final pulumi.Input<String?>? sshKnownHosts;

  /// The interval at which to re-reconcile the cluster git repository source with the remote.
  final pulumi.Input<double?>? syncIntervalInSeconds;

  /// The maximum time to attempt to reconcile the cluster git repository source with the remote.
  final pulumi.Input<double?>? timeoutInSeconds;

  /// The URL to sync for the flux configuration git repository.
  final pulumi.Input<String?>? url;

  /// Creates a new [GitRepositoryDefinitionResponse].
  /// [httpsCACert] Base64-encoded HTTPS certificate authority contents used to access git private git repositories over HTTPS
  /// [httpsUser] Plaintext HTTPS username used to access private git repositories over HTTPS
  /// [localAuthRef] Name of a local secret on the Kubernetes cluster to use as the authentication secret rather than the managed or user-provided configuration secrets.
  /// [repositoryRef] The source reference for the GitRepository object.
  /// [sshKnownHosts] Base64-encoded known_hosts value containing public SSH keys required to access private git repositories over SSH
  /// [syncIntervalInSeconds] The interval at which to re-reconcile the cluster git repository source with the remote.
  /// [timeoutInSeconds] The maximum time to attempt to reconcile the cluster git repository source with the remote.
  /// [url] The URL to sync for the flux configuration git repository.
  new({
    this.httpsCACert,
    this.httpsUser,
    this.localAuthRef,
    this.repositoryRef,
    this.sshKnownHosts,
    pulumi.Input<double?>? syncIntervalInSeconds,
    pulumi.Input<double?>? timeoutInSeconds,
    this.url,
  }) : syncIntervalInSeconds =
           syncIntervalInSeconds ?? pulumi.Input.fromValue(600),
       timeoutInSeconds = timeoutInSeconds ?? pulumi.Input.fromValue(600);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpsCACert': ?httpsCACert,
      'httpsUser': ?httpsUser,
      'localAuthRef': ?localAuthRef,
      'repositoryRef':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryRefDefinitionResponse,
            Map<String, dynamic>
          >(repositoryRef, (value) => value.toMap()),
      'sshKnownHosts': ?sshKnownHosts,
      'syncIntervalInSeconds': ?syncIntervalInSeconds,
      'timeoutInSeconds': ?timeoutInSeconds,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpsCACert: pulumi.decodeOptionalInput(
        map['httpsCACert'],
        pulumi.decodeString,
      ),
      httpsUser: pulumi.decodeOptionalInput(
        map['httpsUser'],
        pulumi.decodeString,
      ),
      localAuthRef: pulumi.decodeOptionalInput(
        map['localAuthRef'],
        pulumi.decodeString,
      ),
      repositoryRef: pulumi.decodeOptionalObjectInput(
        map['repositoryRef'],
        RepositoryRefDefinitionResponse.fromMap,
      ),
      sshKnownHosts: pulumi.decodeOptionalInput(
        map['sshKnownHosts'],
        pulumi.decodeString,
      ),
      syncIntervalInSeconds: pulumi.decodeOptionalInput(
        map['syncIntervalInSeconds'],
        pulumi.decodeNumber,
      ),
      timeoutInSeconds: pulumi.decodeOptionalInput(
        map['timeoutInSeconds'],
        pulumi.decodeNumber,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
