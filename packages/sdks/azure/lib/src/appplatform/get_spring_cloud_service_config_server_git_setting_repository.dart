// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_spring_cloud_service_config_server_git_setting_repository_http_basic_auth.dart';
import 'get_spring_cloud_service_config_server_git_setting_repository_ssh_auth.dart';

class const GetSpringCloudServiceConfigServerGitSettingRepository({
  /// A `httpBasicAuth` block as defined below.
  required final pulumi.Input<
    List<GetSpringCloudServiceConfigServerGitSettingRepositoryHttpBasicAuth>
  >
  httpBasicAuths,

  /// The default label of the Git repository, which is a branch name, tag name, or commit-id of the repository
  required final pulumi.Input<String> label,

  /// Specifies The name of the Spring Cloud Service resource.
  required final pulumi.Input<String> name,

  /// An array of strings used to match an application name. For each pattern, use the `{application}/{profile}` format with wildcards.
  required final pulumi.Input<List<String>> patterns,

  /// An array of strings used to search subdirectories of the Git repository.
  required final pulumi.Input<List<String>> searchPaths,

  /// A `sshAuth` block as defined below.
  required final pulumi.Input<
    List<GetSpringCloudServiceConfigServerGitSettingRepositorySshAuth>
  >
  sshAuths,

  /// The URI of the Git repository
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpBasicAuths':
          pulumi.Input.mapInputValue<
            List<
              GetSpringCloudServiceConfigServerGitSettingRepositoryHttpBasicAuth
            >,
            List<Map<String, dynamic>>
          >(
            httpBasicAuths,
            (value) =>
                pulumi.Input.encodeList<
                  GetSpringCloudServiceConfigServerGitSettingRepositoryHttpBasicAuth,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'label': label,
      'name': name,
      'patterns': patterns,
      'searchPaths': searchPaths,
      'sshAuths':
          pulumi.Input.mapInputValue<
            List<GetSpringCloudServiceConfigServerGitSettingRepositorySshAuth>,
            List<Map<String, dynamic>>
          >(
            sshAuths,
            (value) =>
                pulumi.Input.encodeList<
                  GetSpringCloudServiceConfigServerGitSettingRepositorySshAuth,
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
          GetSpringCloudServiceConfigServerGitSettingRepositoryHttpBasicAuth
              .fromMap,
        ),
      ),
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      patterns: pulumi.decodeInput(
        map['patterns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      searchPaths: pulumi.decodeInput(
        map['searchPaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sshAuths: pulumi.decodeInput(
        map['sshAuths'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSpringCloudServiceConfigServerGitSettingRepositorySshAuth.fromMap,
        ),
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
