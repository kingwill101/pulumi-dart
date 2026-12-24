// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Key resources.
class const KeyState({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Arbitrary map of values that, when changed, will trigger a new key to be generated.
  final pulumi.Input<Map<String, String>?>? keepers,

  /// The algorithm used to generate the key. KEY_ALG_RSA_2048 is the default algorithm.
  /// Valid values are listed at
  /// [ServiceAccountPrivateKeyType](https://cloud.google.com/iam/reference/rest/v1/projects.serviceAccounts.keys#ServiceAccountKeyAlgorithm)
  /// (only used on create)
  final pulumi.Input<String?>? keyAlgorithm,

  /// The name used for this key pair
  final pulumi.Input<String?>? name,

  /// The private key in JSON format, base64 encoded. This is what you normally get as a file when creating
  /// service account keys through the CLI or web console. This is only populated when creating a new key.
  final pulumi.Input<String?>? privateKey,

  /// The output format of the private key. TYPE_GOOGLE_CREDENTIALS_FILE is the default output format.
  final pulumi.Input<String?>? privateKeyType,

  /// The public key, base64 encoded
  final pulumi.Input<String?>? publicKey,

  /// Public key data to create a service account key for given service account. The expected format for this field is a base64 encoded X509_PEM and it conflicts with `publicKeyType` and `privateKeyType`.
  final pulumi.Input<String?>? publicKeyData,

  /// The output format of the public key requested. TYPE_X509_PEM_FILE is the default output format.
  final pulumi.Input<String?>? publicKeyType,

  /// The Service account id of the Key. This can be a string in the format
  /// `{ACCOUNT}` or `projects/{PROJECT_ID}/serviceAccounts/{ACCOUNT}`. If the `{ACCOUNT}`-only syntax is used, either
  /// the **full** email address of the service account or its name can be specified as a value, in which case the project will
  /// automatically be inferred from the account. Otherwise, if the `projects/{PROJECT_ID}/serviceAccounts/{ACCOUNT}`
  /// syntax is used, the `{ACCOUNT}` specified can be the full email address of the service account or the service account's
  /// unique id. Substituting `-` as a wildcard for the `{PROJECT_ID}` will infer the project from the account.
  final pulumi.Input<String?>? serviceAccountId,

  /// The key can be used after this timestamp. A timestamp in RFC3339 UTC "Zulu" format, accurate to nanoseconds. Example: "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? validAfter,

  /// The key can be used before this timestamp.
  /// A timestamp in RFC3339 UTC "Zulu" format, accurate to nanoseconds. Example: "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? validBefore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'keepers': ?keepers,
      'keyAlgorithm': ?keyAlgorithm,
      'name': ?name,
      'privateKey': ?privateKey,
      'privateKeyType': ?privateKeyType,
      'publicKey': ?publicKey,
      'publicKeyData': ?publicKeyData,
      'publicKeyType': ?publicKeyType,
      'serviceAccountId': ?serviceAccountId,
      'validAfter': ?validAfter,
      'validBefore': ?validBefore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      keepers: pulumi.decodeOptionalInput(
        map['keepers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      keyAlgorithm: pulumi.decodeOptionalInput(
        map['keyAlgorithm'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        pulumi.decodeString,
      ),
      privateKeyType: pulumi.decodeOptionalInput(
        map['privateKeyType'],
        pulumi.decodeString,
      ),
      publicKey: pulumi.decodeOptionalInput(
        map['publicKey'],
        pulumi.decodeString,
      ),
      publicKeyData: pulumi.decodeOptionalInput(
        map['publicKeyData'],
        pulumi.decodeString,
      ),
      publicKeyType: pulumi.decodeOptionalInput(
        map['publicKeyType'],
        pulumi.decodeString,
      ),
      serviceAccountId: pulumi.decodeOptionalInput(
        map['serviceAccountId'],
        pulumi.decodeString,
      ),
      validAfter: pulumi.decodeOptionalInput(
        map['validAfter'],
        pulumi.decodeString,
      ),
      validBefore: pulumi.decodeOptionalInput(
        map['validBefore'],
        pulumi.decodeString,
      ),
    );
  }
}
