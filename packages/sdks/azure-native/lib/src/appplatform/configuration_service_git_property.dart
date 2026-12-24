// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_service_git_repository.dart';

/// Property of git environment.
class const ConfigurationServiceGitProperty({
  /// Repositories of Application Configuration Service git property.
  final pulumi.Input<List<ConfigurationServiceGitRepository>?>? repositories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'repositories':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigurationServiceGitRepository>,
            List<Map<String, dynamic>>
          >(
            repositories,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationServiceGitRepository,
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
          ConfigurationServiceGitRepository.fromMap,
        ),
      ),
    );
  }
}
