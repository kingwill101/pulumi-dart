// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_projects_filter.dart';
import 'get_projects_project.dart';
import 'get_projects_sort.dart';

/// Result data returned by getProjects.
class const GetProjectsResult({
  final List<GetProjectsFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A set of projects satisfying any `filter` and `sort` criteria. Each project has
  /// the following attributes:
  final List<GetProjectsProject>? projects,
  final List<GetProjectsSort>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetProjectsFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'projects': ?switch (projects) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetProjectsProject, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'sorts': ?switch (sorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetProjectsSort, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetProjectsFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      projects: pulumi.decodeOptional(
        map['projects'],
        (value) => pulumi.decodeObjectList(value, GetProjectsProject.fromMap),
      ),
      sorts: pulumi.decodeOptional(
        map['sorts'],
        (value) => pulumi.decodeObjectList(value, GetProjectsSort.fromMap),
      ),
    );
  }
}
