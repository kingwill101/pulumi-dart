// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_project_project.dart';

/// Result data returned by getProject.
class const GetProjectResult({
  final String? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A list of projects matching the provided filter. Structure is defined below.
  final List<GetProjectProject>? projects,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'id': ?id,
      'projects': ?switch (projects) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetProjectProject, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      projects: pulumi.decodeOptional(
        map['projects'],
        (value) => pulumi.decodeObjectList(value, GetProjectProject.fromMap),
      ),
    );
  }
}
