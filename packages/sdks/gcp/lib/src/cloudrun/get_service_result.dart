// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_metadata.dart';
import 'get_service_status.dart';
import 'get_service_template.dart';
import 'get_service_traffic.dart';

/// Result data returned by getService.
class const GetServiceResult({
  final bool? autogenerateRevisionName,
  final String? deletionPolicy,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final List<GetServiceMetadata>? metadatas,
  final String? name,
  final String? project,
  final List<GetServiceStatus>? statuses,
  final List<GetServiceTemplate>? templates,
  final List<GetServiceTraffic>? traffics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autogenerateRevisionName': ?autogenerateRevisionName,
      'deletionPolicy': ?deletionPolicy,
      'id': ?id,
      'location': ?location,
      'metadatas': ?switch (metadatas) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServiceMetadata, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'name': ?name,
      'project': ?project,
      'statuses': ?switch (statuses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServiceStatus, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'templates': ?switch (templates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServiceTemplate, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'traffics': ?switch (traffics) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServiceTraffic, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autogenerateRevisionName: pulumi.decodeOptional(
        map['autogenerateRevisionName'],
        pulumi.decodeBool,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      metadatas: pulumi.decodeOptional(
        map['metadatas'],
        (value) => pulumi.decodeObjectList(value, GetServiceMetadata.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      statuses: pulumi.decodeOptional(
        map['statuses'],
        (value) => pulumi.decodeObjectList(value, GetServiceStatus.fromMap),
      ),
      templates: pulumi.decodeOptional(
        map['templates'],
        (value) => pulumi.decodeObjectList(value, GetServiceTemplate.fromMap),
      ),
      traffics: pulumi.decodeOptional(
        map['traffics'],
        (value) => pulumi.decodeObjectList(value, GetServiceTraffic.fromMap),
      ),
    );
  }
}
