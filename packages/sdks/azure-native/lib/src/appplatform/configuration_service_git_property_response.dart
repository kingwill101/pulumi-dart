// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_service_git_repository_response.dart';

/// Property of git environment.
class const ConfigurationServiceGitPropertyResponse({
  /// Repositories of Application Configuration Service git property.
  final pulumi.Input<List<ConfigurationServiceGitRepositoryResponse>?>?
  repositories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'repositories':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigurationServiceGitRepositoryResponse>,
            List<Map<String, dynamic>>
          >(
            repositories,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationServiceGitRepositoryResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      repositories: pulumi.decodeOptionalInput(
        map['repositories'],
        (value) => pulumi.decodeObjectList(
          value,
          ConfigurationServiceGitRepositoryResponse.fromMap,
        ),
      ),
    );
  }
}
