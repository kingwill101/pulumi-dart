// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spring_cloud_service_config_server_git_setting_http_basic_auth.dart';
import 'spring_cloud_service_config_server_git_setting_repository.dart';
import 'spring_cloud_service_config_server_git_setting_ssh_auth.dart';

class const SpringCloudServiceConfigServerGitSetting({
  /// A `httpBasicAuth` block as defined below.
  final pulumi.Input<SpringCloudServiceConfigServerGitSettingHttpBasicAuth?>?
  httpBasicAuth,

  /// The default label of the Git repository, should be the branch name, tag name, or commit-id of the repository.
  final pulumi.Input<String?>? label,

  /// One or more `repository` blocks as defined below.
  final pulumi.Input<List<SpringCloudServiceConfigServerGitSettingRepository>?>?
  repositories,

  /// An array of strings used to search subdirectories of the Git repository.
  final pulumi.Input<List<String>?>? searchPaths,

  /// A `sshAuth` block as defined below.
  final pulumi.Input<SpringCloudServiceConfigServerGitSettingSshAuth?>? sshAuth,

  /// The URI of the default Git repository used as the Config Server back end, should be started with `http://`, `https://`, `git@`, or `ssh://`.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpBasicAuth':
          ?pulumi.Input.mapOptionalInputValue<
            SpringCloudServiceConfigServerGitSettingHttpBasicAuth,
            Map<String, dynamic>
          >(httpBasicAuth, (value) => value.toMap()),
      'label': ?label,
      'repositories':
          ?pulumi.Input.mapOptionalInputValue<
            List<SpringCloudServiceConfigServerGitSettingRepository>,
            List<Map<String, dynamic>>
          >(
            repositories,
            (value) =>
                pulumi.Input.encodeList<
                  SpringCloudServiceConfigServerGitSettingRepository,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'searchPaths': ?searchPaths,
      'sshAuth':
          ?pulumi.Input.mapOptionalInputValue<
            SpringCloudServiceConfigServerGitSettingSshAuth,
            Map<String, dynamic>
          >(sshAuth, (value) => value.toMap()),
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpBasicAuth: pulumi.decodeOptionalObjectInput(
        map['httpBasicAuth'],
        SpringCloudServiceConfigServerGitSettingHttpBasicAuth.fromMap,
      ),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      repositories: pulumi.decodeOptionalInput(
        map['repositories'],
        (value) => pulumi.decodeObjectList(
          value,
          SpringCloudServiceConfigServerGitSettingRepository.fromMap,
        ),
      ),
      searchPaths: pulumi.decodeOptionalInput(
        map['searchPaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sshAuth: pulumi.decodeOptionalObjectInput(
        map['sshAuth'],
        SpringCloudServiceConfigServerGitSettingSshAuth.fromMap,
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
