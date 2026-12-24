// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_source_credentials.dart';
import 'data_source_parameters.dart';
import 'data_source_permission.dart';
import 'data_source_ssl_properties.dart';
import 'data_source_vpc_connection_properties.dart';

/// Input properties used for looking up and filtering DataSource resources.
class const DataSourceState({
  /// ARN of the data source
  final pulumi.Input<String?>? arn,

  /// AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? awsAccountId,

  /// Credentials Amazon QuickSight uses to connect to your underlying source. See `credentials` Block below for more details.
  final pulumi.Input<DataSourceCredentials?>? credentials,

  /// Identifier for the data source.
  final pulumi.Input<String?>? dataSourceId,

  /// Name for the data source, maximum of 128 characters.
  final pulumi.Input<String?>? name,

  /// Parameters used to connect to this data source (exactly one). See `parameters` Block for details.
  final pulumi.Input<DataSourceParameters?>? parameters,

  /// Set of resource permissions on the data source. Maximum of 64 items. See `permission` Block below for more details.
  final pulumi.Input<List<DataSourcePermission>?>? permissions,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Secure Socket Layer (SSL) properties that apply when Amazon QuickSight connects to your underlying source. See `sslProperties` Block below for more details.
  final pulumi.Input<DataSourceSslProperties?>? sslProperties,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Type of the data source. See the [AWS Documentation](https://docs.aws.amazon.com/quicksight/latest/APIReference/API_CreateDataSource.html#QS-CreateDataSource-request-Type) for the complete list of valid values.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? type,

  /// Use this parameter only when you want Amazon QuickSight to use a VPC connection when connecting to your underlying source. See `vpcConnectionProperties` Block below for more details.
  final pulumi.Input<DataSourceVpcConnectionProperties?>?
  vpcConnectionProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'awsAccountId': ?awsAccountId,
      'credentials':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceCredentials,
            Map<String, dynamic>
          >(credentials, (value) => value.toMap()),
      'dataSourceId': ?dataSourceId,
      'name': ?name,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceParameters,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
      'permissions':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataSourcePermission>,
            List<Map<String, dynamic>>
          >(
            permissions,
            (value) =>
                pulumi.Input.encodeList<
                  DataSourcePermission,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'sslProperties':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceSslProperties,
            Map<String, dynamic>
          >(sslProperties, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'type': ?type,
      'vpcConnectionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceVpcConnectionProperties,
            Map<String, dynamic>
          >(vpcConnectionProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      credentials: pulumi.decodeOptionalObjectInput(
        map['credentials'],
        DataSourceCredentials.fromMap,
      ),
      dataSourceId: pulumi.decodeOptionalInput(
        map['dataSourceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalObjectInput(
        map['parameters'],
        DataSourceParameters.fromMap,
      ),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeObjectList(value, DataSourcePermission.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sslProperties: pulumi.decodeOptionalObjectInput(
        map['sslProperties'],
        DataSourceSslProperties.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      vpcConnectionProperties: pulumi.decodeOptionalObjectInput(
        map['vpcConnectionProperties'],
        DataSourceVpcConnectionProperties.fromMap,
      ),
    );
  }
}
