// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_authentication_configuration.dart';
import 'connection_physical_connection_requirements.dart';

/// Input properties used for looking up and filtering Connection resources.
class const ConnectionState({
  /// ARN of the Glue Connection.
  final pulumi.Input<String?>? arn,

  /// Map of key-value pairs used as connection properties specific to the Athena compute environment.
  final pulumi.Input<Map<String, String>?>? athenaProperties,

  /// Configuration block for authentication options. See `authenticationConfiguration` below.
  final pulumi.Input<ConnectionAuthenticationConfiguration?>?
  authenticationConfiguration,

  /// ID of the Data Catalog in which to create the connection. If none is supplied, the AWS account ID is used by default.
  final pulumi.Input<String?>? catalogId,

  /// Map of key-value pairs used as parameters for this connection. For more information, see the [AWS Documentation](https://docs.aws.amazon.com/glue/latest/dg/connection-properties.html).
  final pulumi.Input<Map<String, String>?>? connectionProperties,

  /// Type of the connection. Valid values: `AZURECOSMOS`, `AZURESQL`, `BIGQUERY`, `CUSTOM`, `DYNAMODB`, `JDBC`, `KAFKA`, `MARKETPLACE`, `MONGODB`, `NETWORK`, `OPENSEARCH`, `SNOWFLAKE`. Defaults to `JDBC`. Some connection types require the `SparkProperties` property with a JSON document that contains the actual connection properties. For specific examples, refer to Example Usage.
  final pulumi.Input<String?>? connectionType,

  /// Description of the connection.
  final pulumi.Input<String?>? description,

  /// List of criteria that can be used in selecting this connection.
  final pulumi.Input<List<String>?>? matchCriterias,

  /// Name of the connection.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Map of physical connection requirements, such as VPC and SecurityGroup. See `physicalConnectionRequirements` below.
  final pulumi.Input<ConnectionPhysicalConnectionRequirements?>?
  physicalConnectionRequirements,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'athenaProperties': ?athenaProperties,
      'authenticationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionAuthenticationConfiguration,
            Map<String, dynamic>
          >(authenticationConfiguration, (value) => value.toMap()),
      'catalogId': ?catalogId,
      'connectionProperties': ?connectionProperties,
      'connectionType': ?connectionType,
      'description': ?description,
      'matchCriterias': ?matchCriterias,
      'name': ?name,
      'physicalConnectionRequirements':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionPhysicalConnectionRequirements,
            Map<String, dynamic>
          >(physicalConnectionRequirements, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      athenaProperties: pulumi.decodeOptionalInput(
        map['athenaProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      authenticationConfiguration: pulumi.decodeOptionalObjectInput(
        map['authenticationConfiguration'],
        ConnectionAuthenticationConfiguration.fromMap,
      ),
      catalogId: pulumi.decodeOptionalInput(
        map['catalogId'],
        pulumi.decodeString,
      ),
      connectionProperties: pulumi.decodeOptionalInput(
        map['connectionProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      connectionType: pulumi.decodeOptionalInput(
        map['connectionType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      matchCriterias: pulumi.decodeOptionalInput(
        map['matchCriterias'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      physicalConnectionRequirements: pulumi.decodeOptionalObjectInput(
        map['physicalConnectionRequirements'],
        ConnectionPhysicalConnectionRequirements.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
