// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FluxConfigurationBucket({
  /// Specifies the plaintext access key used to securely access the S3 bucket.
  final pulumi.Input<String?>? accessKey,

  /// Specifies the bucket name to sync from the url endpoint for the flux configuration.
  required final pulumi.Input<String> bucketName,

  /// Specifies the name of a local secret on the Kubernetes cluster to use as the authentication secret rather than the managed or user-provided configuration secrets. It must be between 1 and 63 characters. It can contain only lowercase letters, numbers, and hyphens (-). It must start and end with a lowercase letter or number.
  final pulumi.Input<String?>? localAuthReference,

  /// Specifies the Base64-encoded secret key used to authenticate with the bucket source.
  final pulumi.Input<String?>? secretKeyBase64,

  /// Specifies the interval at which to re-reconcile the cluster git repository source with the remote. Defaults to `600`.
  final pulumi.Input<int?>? syncIntervalInSeconds,

  /// Specifies the maximum time to attempt to reconcile the cluster git repository source with the remote. Defaults to `600`.
  final pulumi.Input<int?>? timeoutInSeconds,

  /// Specify whether to communicate with a bucket using TLS is enabled. Defaults to `true`.
  final pulumi.Input<bool?>? tlsEnabled,

  /// Specifies the URL to sync for the flux configuration S3 bucket. It must start with `http://` or `https://`.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKey': ?accessKey,
      'bucketName': bucketName,
      'localAuthReference': ?localAuthReference,
      'secretKeyBase64': ?secretKeyBase64,
      'syncIntervalInSeconds': ?syncIntervalInSeconds,
      'timeoutInSeconds': ?timeoutInSeconds,
      'tlsEnabled': ?tlsEnabled,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKey: pulumi.decodeOptionalInput(
        map['accessKey'],
        pulumi.decodeString,
      ),
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      localAuthReference: pulumi.decodeOptionalInput(
        map['localAuthReference'],
        pulumi.decodeString,
      ),
      secretKeyBase64: pulumi.decodeOptionalInput(
        map['secretKeyBase64'],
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
      tlsEnabled: pulumi.decodeOptionalInput(
        map['tlsEnabled'],
        pulumi.decodeBool,
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
