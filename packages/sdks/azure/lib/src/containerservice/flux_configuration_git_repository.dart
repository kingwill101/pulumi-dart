// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FluxConfigurationGitRepository({
  /// Specifies the Base64-encoded HTTPS certificate authority contents used to access git private git repositories over HTTPS.
  final pulumi.Input<String?>? httpsCaCertBase64,

  /// Specifies the Base64-encoded HTTPS personal access token or password that will be used to access the repository.
  final pulumi.Input<String?>? httpsKeyBase64,

  /// Specifies the plaintext HTTPS username used to access private git repositories over HTTPS.
  final pulumi.Input<String?>? httpsUser,

  /// Specifies the name of a local secret on the Kubernetes cluster to use as the authentication secret rather than the managed or user-provided configuration secrets. It must be between 1 and 63 characters. It can contain only lowercase letters, numbers, and hyphens (-). It must start and end with a lowercase letter or number.
  final pulumi.Input<String?>? localAuthReference,

  /// Specifies the OIDC provider used for workload identity federation authentication against git repositories. Possible values are `Azure`, `Generic`, `GitHub`.
  final pulumi.Input<String?>? provider,

  /// Specifies the source reference type for the GitRepository object. Possible values are `branch`, `commit`, `semver` and `tag`.
  required final pulumi.Input<String> referenceType,

  /// Specifies the source reference value for the GitRepository object.
  required final pulumi.Input<String> referenceValue,

  /// Specifies the Base64-encoded knownHosts value containing public SSH keys required to access private git repositories over SSH.
  final pulumi.Input<String?>? sshKnownHostsBase64,

  /// Specifies the Base64-encoded SSH private key in PEM format.
  final pulumi.Input<String?>? sshPrivateKeyBase64,

  /// Specifies the interval at which to re-reconcile the cluster git repository source with the remote. Defaults to `600`.
  final pulumi.Input<int?>? syncIntervalInSeconds,

  /// Specifies the maximum time to attempt to reconcile the cluster git repository source with the remote. Defaults to `600`.
  final pulumi.Input<int?>? timeoutInSeconds,

  /// Specifies the URL to sync for the flux configuration git repository. It must start with `http://`, `https://`, `git@` or `ssh://`.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpsCaCertBase64': ?httpsCaCertBase64,
      'httpsKeyBase64': ?httpsKeyBase64,
      'httpsUser': ?httpsUser,
      'localAuthReference': ?localAuthReference,
      'provider': ?provider,
      'referenceType': referenceType,
      'referenceValue': referenceValue,
      'sshKnownHostsBase64': ?sshKnownHostsBase64,
      'sshPrivateKeyBase64': ?sshPrivateKeyBase64,
      'syncIntervalInSeconds': ?syncIntervalInSeconds,
      'timeoutInSeconds': ?timeoutInSeconds,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpsCaCertBase64: pulumi.decodeOptionalInput(
        map['httpsCaCertBase64'],
        pulumi.decodeString,
      ),
      httpsKeyBase64: pulumi.decodeOptionalInput(
        map['httpsKeyBase64'],
        pulumi.decodeString,
      ),
      httpsUser: pulumi.decodeOptionalInput(
        map['httpsUser'],
        pulumi.decodeString,
      ),
      localAuthReference: pulumi.decodeOptionalInput(
        map['localAuthReference'],
        pulumi.decodeString,
      ),
      provider: pulumi.decodeOptionalInput(
        map['provider'],
        pulumi.decodeString,
      ),
      referenceType: pulumi.decodeInput(
        map['referenceType'],
        pulumi.decodeString,
      ),
      referenceValue: pulumi.decodeInput(
        map['referenceValue'],
        pulumi.decodeString,
      ),
      sshKnownHostsBase64: pulumi.decodeOptionalInput(
        map['sshKnownHostsBase64'],
        pulumi.decodeString,
      ),
      sshPrivateKeyBase64: pulumi.decodeOptionalInput(
        map['sshPrivateKeyBase64'],
        pulumi.decodeString,
      ),
      syncIntervalInSeconds: pulumi.decodeOptionalInput(
        map['syncIntervalInSeconds'],
        pulumi.decodeInt,
      ),
      timeoutInSeconds: pulumi.decodeOptionalInput(
        map['timeoutInSeconds'],
        pulumi.decodeInt,
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
