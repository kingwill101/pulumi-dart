// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Git repository property payload for Application Configuration Service
class const ConfigurationServiceGitRepositoryResponse({
  /// Resource Id of CA certificate for https URL of Git repository.
  final pulumi.Input<String?>? caCertResourceId,

  /// Git libraries used to support various repository providers
  final pulumi.Input<String?>? gitImplementation,

  /// Public sshKey of git repository.
  final pulumi.Input<String?>? hostKey,

  /// SshKey algorithm of git repository.
  final pulumi.Input<String?>? hostKeyAlgorithm,

  /// Label of the repository
  required final pulumi.Input<String> label,

  /// Name of the repository
  required final pulumi.Input<String> name,

  /// Password of git repository basic auth.
  final pulumi.Input<String?>? password,

  /// Collection of patterns of the repository
  required final pulumi.Input<List<String>> patterns,

  /// Private sshKey algorithm of git repository.
  final pulumi.Input<String?>? privateKey,

  /// Searching path of the repository
  final pulumi.Input<List<String>?>? searchPaths,

  /// Strict host key checking or not.
  final pulumi.Input<bool?>? strictHostKeyChecking,

  /// URI of the repository
  required final pulumi.Input<String> uri,

  /// Username of git repository basic auth.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCertResourceId': ?caCertResourceId,
      'gitImplementation': ?gitImplementation,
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
      caCertResourceId: pulumi.decodeOptionalInput(
        map['caCertResourceId'],
        pulumi.decodeString,
      ),
      gitImplementation: pulumi.decodeOptionalInput(
        map['gitImplementation'],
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
