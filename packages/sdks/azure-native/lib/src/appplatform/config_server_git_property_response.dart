// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'git_pattern_repository_response.dart';

/// Property of git.
class const ConfigServerGitPropertyResponse({
  /// Public sshKey of git repository.
  final pulumi.Input<String?>? hostKey,

  /// SshKey algorithm of git repository.
  final pulumi.Input<String?>? hostKeyAlgorithm,

  /// Label of the repository
  final pulumi.Input<String?>? label,

  /// Password of git repository basic auth.
  final pulumi.Input<String?>? password,

  /// Private sshKey algorithm of git repository.
  final pulumi.Input<String?>? privateKey,

  /// Repositories of git.
  final pulumi.Input<List<GitPatternRepositoryResponse>?>? repositories,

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
      'hostKey': ?hostKey,
      'hostKeyAlgorithm': ?hostKeyAlgorithm,
      'label': ?label,
      'password': ?password,
      'privateKey': ?privateKey,
      'repositories':
          ?pulumi.Input.mapOptionalInputValue<
            List<GitPatternRepositoryResponse>,
            List<Map<String, dynamic>>
          >(
            repositories,
            (value) =>
                pulumi.Input.encodeList<
                  GitPatternRepositoryResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'searchPaths': ?searchPaths,
      'strictHostKeyChecking': ?strictHostKeyChecking,
      'uri': uri,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostKey: pulumi.decodeOptionalInput(map['hostKey'], pulumi.decodeString),
      hostKeyAlgorithm: pulumi.decodeOptionalInput(
        map['hostKeyAlgorithm'],
        pulumi.decodeString,
      ),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        pulumi.decodeString,
      ),
      repositories: pulumi.decodeOptionalInput(
        map['repositories'],
        (value) => pulumi.decodeObjectList(
          value,
          GitPatternRepositoryResponse.fromMap,
        ),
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
