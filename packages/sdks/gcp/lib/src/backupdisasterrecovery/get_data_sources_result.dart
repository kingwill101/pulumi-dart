// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_sources_data_source.dart';

/// Result data returned by getDataSources.
class const GetDataSourcesResult({
  final String? backupVaultId,

  /// A list of Data Sources matching the criteria.
  final List<GetDataSourcesDataSource>? dataSources,
  final String? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The location of the GCP resource.
  final String? location,
  final String? orderBy,
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupVaultId': ?backupVaultId,
      'dataSources': ?switch (dataSources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDataSourcesDataSource,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filter': ?filter,
      'id': ?id,
      'location': ?location,
      'orderBy': ?orderBy,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupVaultId: pulumi.decodeOptional(
        map['backupVaultId'],
        pulumi.decodeString,
      ),
      dataSources: pulumi.decodeOptional(
        map['dataSources'],
        (value) =>
            pulumi.decodeObjectList(value, GetDataSourcesDataSource.fromMap),
      ),
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      orderBy: pulumi.decodeOptional(map['orderBy'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
