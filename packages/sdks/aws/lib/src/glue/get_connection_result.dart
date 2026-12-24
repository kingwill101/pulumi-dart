// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_connection_authentication_configuration.dart';
import 'get_connection_physical_connection_requirement.dart';

/// Result data returned by getConnection.
class const GetConnectionResult({
  /// ARN of the Glue Connection.
  final String? arn,

  /// Map of connection properties specific to the Athena compute environment.
  final Map<String, String>? athenaProperties,

  /// Configuration block for authentication options. See `authenticationConfiguration` Block for details.
  final List<GetConnectionAuthenticationConfiguration>?
  authenticationConfigurations,

  /// Catalog ID of the Glue Connection.
  final String? catalogId,

  /// Map of connection properties.
  final Map<String, String>? connectionProperties,

  /// Type of Glue Connection.
  final String? connectionType,

  /// Description of the connection.
  final String? description,
  final String? id,

  /// List of criteria that can be used in selecting this connection.
  final List<String>? matchCriterias,

  /// Name of the Glue Connection.
  final String? name,

  /// Map of physical connection requirements, such as VPC and SecurityGroup. See `physicalConnectionRequirements` Block for details.
  final List<GetConnectionPhysicalConnectionRequirement>?
  physicalConnectionRequirements,
  final String? region,

  /// Tags assigned to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'athenaProperties': ?athenaProperties,
      'authenticationConfigurations': ?switch (authenticationConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetConnectionAuthenticationConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'catalogId': ?catalogId,
      'connectionProperties': ?connectionProperties,
      'connectionType': ?connectionType,
      'description': ?description,
      'id': ?id,
      'matchCriterias': ?matchCriterias,
      'name': ?name,
      'physicalConnectionRequirements':
          ?switch (physicalConnectionRequirements) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                GetConnectionPhysicalConnectionRequirement,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      athenaProperties: pulumi.decodeOptional(
        map['athenaProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      authenticationConfigurations: pulumi.decodeOptional(
        map['authenticationConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConnectionAuthenticationConfiguration.fromMap,
        ),
      ),
      catalogId: pulumi.decodeOptional(map['catalogId'], pulumi.decodeString),
      connectionProperties: pulumi.decodeOptional(
        map['connectionProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      connectionType: pulumi.decodeOptional(
        map['connectionType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      matchCriterias: pulumi.decodeOptional(
        map['matchCriterias'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      physicalConnectionRequirements: pulumi.decodeOptional(
        map['physicalConnectionRequirements'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConnectionPhysicalConnectionRequirement.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
