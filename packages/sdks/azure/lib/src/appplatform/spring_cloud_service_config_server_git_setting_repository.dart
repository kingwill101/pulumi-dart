// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spring_cloud_service_config_server_git_setting_repository_http_basic_auth.dart';
import 'spring_cloud_service_config_server_git_setting_repository_ssh_auth.dart';

class const SpringCloudServiceConfigServerGitSettingRepository({
  /// A `httpBasicAuth` block as defined below.
  final pulumi.Input<
    SpringCloudServiceConfigServerGitSettingRepositoryHttpBasicAuth?
  >?
  httpBasicAuth,

  /// The default label of the Git repository, should be the branch name, tag name, or commit-id of the repository.
  final pulumi.Input<String?>? label,

  /// A name to identify on the Git repository, required only if repos exists.
  required final pulumi.Input<String> name,

  /// An array of strings used to match an application name. For each pattern, use the `{application}/{profile}` format with wildcards.
  final pulumi.Input<List<String>?>? patterns,

  /// An array of strings used to search subdirectories of the Git repository.
  final pulumi.Input<List<String>?>? searchPaths,

  /// A `sshAuth` block as defined below.
  final pulumi.Input<
    SpringCloudServiceConfigServerGitSettingRepositorySshAuth?
  >?
  sshAuth,

  /// The URI of the Git repository that's used as the Config Server back end should be started with `http://`, `https://`, `git@`, or `ssh://`.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpBasicAuth':
          ?pulumi.Input.mapOptionalInputValue<
            SpringCloudServiceConfigServerGitSettingRepositoryHttpBasicAuth,
            Map<String, dynamic>
          >(httpBasicAuth, (value) => value.toMap()),
      'label': ?label,
      'name': name,
      'patterns': ?patterns,
      'searchPaths': ?searchPaths,
      'sshAuth':
          ?pulumi.Input.mapOptionalInputValue<
            SpringCloudServiceConfigServerGitSettingRepositorySshAuth,
            Map<String, dynamic>
          >(sshAuth, (value) => value.toMap()),
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpBasicAuth: pulumi.decodeOptionalObjectInput(
        map['httpBasicAuth'],
        SpringCloudServiceConfigServerGitSettingRepositoryHttpBasicAuth.fromMap,
      ),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      patterns: pulumi.decodeOptionalInput(
        map['patterns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      searchPaths: pulumi.decodeOptionalInput(
        map['searchPaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sshAuth: pulumi.decodeOptionalObjectInput(
        map['sshAuth'],
        SpringCloudServiceConfigServerGitSettingRepositorySshAuth.fromMap,
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
