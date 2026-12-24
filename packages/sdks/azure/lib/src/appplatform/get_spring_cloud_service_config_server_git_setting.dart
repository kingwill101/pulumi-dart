// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_spring_cloud_service_config_server_git_setting_http_basic_auth.dart';
import 'get_spring_cloud_service_config_server_git_setting_repository.dart';
import 'get_spring_cloud_service_config_server_git_setting_ssh_auth.dart';

class const GetSpringCloudServiceConfigServerGitSetting({
  /// A `httpBasicAuth` block as defined below.
  required final pulumi.Input<
    List<GetSpringCloudServiceConfigServerGitSettingHttpBasicAuth>
  >
  httpBasicAuths,

  /// The default label of the Git repository, which is a branch name, tag name, or commit-id of the repository
  required final pulumi.Input<String> label,

  /// One or more `repository` blocks as defined below.
  required final pulumi.Input<
    List<GetSpringCloudServiceConfigServerGitSettingRepository>
  >
  repositories,

  /// An array of strings used to search subdirectories of the Git repository.
  required final pulumi.Input<List<String>> searchPaths,

  /// A `sshAuth` block as defined below.
  required final pulumi.Input<
    List<GetSpringCloudServiceConfigServerGitSettingSshAuth>
  >
  sshAuths,

  /// The URI of the Git repository
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpBasicAuths':
          pulumi.Input.mapInputValue<
            List<GetSpringCloudServiceConfigServerGitSettingHttpBasicAuth>,
            List<Map<String, dynamic>>
          >(
            httpBasicAuths,
            (value) =>
                pulumi.Input.encodeList<
                  GetSpringCloudServiceConfigServerGitSettingHttpBasicAuth,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'label': label,
      'repositories':
          pulumi.Input.mapInputValue<
            List<GetSpringCloudServiceConfigServerGitSettingRepository>,
            List<Map<String, dynamic>>
          >(
            repositories,
            (value) =>
                pulumi.Input.encodeList<
                  GetSpringCloudServiceConfigServerGitSettingRepository,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'searchPaths': searchPaths,
      'sshAuths':
          pulumi.Input.mapInputValue<
            List<GetSpringCloudServiceConfigServerGitSettingSshAuth>,
            List<Map<String, dynamic>>
          >(
            sshAuths,
            (value) =>
                pulumi.Input.encodeList<
                  GetSpringCloudServiceConfigServerGitSettingSshAuth,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpBasicAuths: pulumi.decodeInput(
        map['httpBasicAuths'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSpringCloudServiceConfigServerGitSettingHttpBasicAuth.fromMap,
        ),
      ),
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      repositories: pulumi.decodeInput(
        map['repositories'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSpringCloudServiceConfigServerGitSettingRepository.fromMap,
        ),
      ),
      searchPaths: pulumi.decodeInput(
        map['searchPaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sshAuths: pulumi.decodeInput(
        map['sshAuths'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSpringCloudServiceConfigServerGitSettingSshAuth.fromMap,
        ),
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
