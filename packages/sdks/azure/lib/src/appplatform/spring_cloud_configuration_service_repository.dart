// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpringCloudConfigurationServiceRepository({
  /// Specifies the ID of the Certificate Authority used when retrieving the Git Repository via HTTPS.
  final pulumi.Input<String?>? caCertificateId,

  /// Specifies the SSH public key of git repository.
  final pulumi.Input<String?>? hostKey,

  /// Specifies the SSH key algorithm of git repository.
  final pulumi.Input<String?>? hostKeyAlgorithm,

  /// Specifies the label of the repository.
  required final pulumi.Input<String> label,

  /// Specifies the name which should be used for this repository.
  required final pulumi.Input<String> name,

  /// Specifies the password of git repository basic auth.
  final pulumi.Input<String?>? password,

  /// Specifies the collection of patterns of the repository.
  required final pulumi.Input<List<String>> patterns,

  /// Specifies the SSH private key of git repository.
  final pulumi.Input<String?>? privateKey,

  /// Specifies a list of searching path of the repository
  final pulumi.Input<List<String>?>? searchPaths,

  /// Specifies whether enable the strict host key checking.
  final pulumi.Input<bool?>? strictHostKeyChecking,

  /// Specifies the URI of the repository.
  required final pulumi.Input<String> uri,

  /// Specifies the username of git repository basic auth.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCertificateId': ?caCertificateId,
      'hostKey': ?hostKey,
      'hostKeyAlgorithm': ?hostKeyAlgorithm,
      'label': label,
      'name': name,
      'password': ?password,
      'patterns': patterns,
      'privateKey': ?privateKey,
      'searchPaths': ?searchPaths,
      'strictHostKeyChecking': ?strictHostKeyChecking,
      'uri': uri,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caCertificateId: pulumi.decodeOptionalInput(
        map['caCertificateId'],
        pulumi.decodeString,
      ),
      hostKey: pulumi.decodeOptionalInput(map['hostKey'], pulumi.decodeString),
      hostKeyAlgorithm: pulumi.decodeOptionalInput(
        map['hostKeyAlgorithm'],
        pulumi.decodeString,
      ),
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      patterns: pulumi.decodeInput(
        map['patterns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        pulumi.decodeString,
      ),
      searchPaths: pulumi.decodeOptionalInput(
        map['searchPaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      strictHostKeyChecking: pulumi.decodeOptionalInput(
        map['strictHostKeyChecking'],
        pulumi.decodeBool,
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
