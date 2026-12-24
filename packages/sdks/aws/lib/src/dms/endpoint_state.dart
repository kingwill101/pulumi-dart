// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_elasticsearch_settings.dart';
import 'endpoint_kafka_settings.dart';
import 'endpoint_kinesis_settings.dart';
import 'endpoint_mongodb_settings.dart';
import 'endpoint_mysql_settings.dart';
import 'endpoint_oracle_settings.dart';
import 'endpoint_postgres_settings.dart';
import 'endpoint_redis_settings.dart';
import 'endpoint_redshift_settings.dart';

/// Input properties used for looking up and filtering Endpoint resources.
class const EndpointState({
  /// ARN for the certificate.
  final pulumi.Input<String?>? certificateArn,

  /// Name of the endpoint database.
  final pulumi.Input<String?>? databaseName,

  /// Configuration block for OpenSearch settings. See below.
  final pulumi.Input<EndpointElasticsearchSettings?>? elasticsearchSettings,

  /// ARN for the endpoint.
  final pulumi.Input<String?>? endpointArn,

  /// Database endpoint identifier. Identifiers must contain from 1 to 255 alphanumeric characters or hyphens, begin with a letter, contain only ASCII letters, digits, and hyphens, not end with a hyphen, and not contain two consecutive hyphens.
  final pulumi.Input<String?>? endpointId,

  /// Type of endpoint. Valid values are `source`, `target`.
  final pulumi.Input<String?>? endpointType,

  /// Type of engine for the endpoint. Valid values are `aurora`, `aurora-postgresql`, `aurora-serverless`, `aurora-postgresql-serverless`,`azuredb`, `azure-sql-managed-instance`, `babelfish`, `db2`, `db2-zos`, `docdb`, `dynamodb`, `elasticsearch`, `kafka`, `kinesis`, `mariadb`, `mongodb`, `mysql`, `opensearch`, `oracle`, `postgres`, `redshift`,`redshift-serverless`, `sqlserver`, `neptune` ,`sybase`. Please note that some of engine names are available only for `target` endpoint type (e.g. `redshift`).
  final pulumi.Input<String?>? engineName,

  /// Additional attributes associated with the connection. For available attributes for a `source` Endpoint, see [Sources for data migration](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Source.html). For available attributes for a `target` Endpoint, see [Targets for data migration](https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Target.html).
  final pulumi.Input<String?>? extraConnectionAttributes,

  /// Configuration block for Kafka settings. See below.
  final pulumi.Input<EndpointKafkaSettings?>? kafkaSettings,

  /// Configuration block for Kinesis settings. See below.
  final pulumi.Input<EndpointKinesisSettings?>? kinesisSettings,

  /// ARN for the KMS key that will be used to encrypt the connection parameters. If you do not specify a value for `kmsKeyArn`, then AWS DMS will use your default encryption key. AWS KMS creates the default encryption key for your AWS account. Your AWS account has a different default encryption key for each AWS region. When `engineName` is `redshift`, `kmsKeyArn` is the KMS Key for the Redshift target and the parameter `redshift_settings.server_side_encryption_kms_key_id` encrypts the S3 intermediate storage.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? kmsKeyArn,

  /// Configuration block for MongoDB settings. See below.
  final pulumi.Input<EndpointMongodbSettings?>? mongodbSettings,

  /// Configuration block for MySQL settings. See below.
  final pulumi.Input<EndpointMysqlSettings?>? mysqlSettings,

  /// Configuration block for Oracle settings. See below.
  final pulumi.Input<EndpointOracleSettings?>? oracleSettings,

  /// Password to be used to login to the endpoint database.
  final pulumi.Input<String?>? password,

  /// Whether to pause associated running replication tasks, regardless if they are managed by Terraform, prior to modifying the endpoint. Only tasks paused by the resource will be restarted after the modification completes. Default is `false`.
  final pulumi.Input<bool?>? pauseReplicationTasks,

  /// Port used by the endpoint database.
  final pulumi.Input<int?>? port,

  /// Configuration block for Postgres settings. See below.
  final pulumi.Input<EndpointPostgresSettings?>? postgresSettings,
  final pulumi.Input<EndpointRedisSettings?>? redisSettings,

  /// Configuration block for Redshift settings. See below.
  final pulumi.Input<EndpointRedshiftSettings?>? redshiftSettings,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the IAM role that specifies AWS DMS as the trusted entity and has the required permissions to access the value in the Secrets Manager secret referred to by `secretsManagerArn`. The role must allow the `iam:PassRole` action.
  ///
  /// &gt; **Note:** You can specify one of two sets of values for these permissions. You can specify the values for this setting and `secretsManagerArn`. Or you can specify clear-text values for `username`, `password` , `serverName`, and `port`. You can't specify both.
  final pulumi.Input<String?>? secretsManagerAccessRoleArn,

  /// Full ARN, partial ARN, or friendly name of the Secrets Manager secret that contains the endpoint connection details. Supported only when `engineName` is `aurora`, `aurora-postgresql`, `mariadb`, `mongodb`, `mysql`, `oracle`, `postgres`, `redshift`, or `sqlserver`.
  final pulumi.Input<String?>? secretsManagerArn,

  /// Host name of the server.
  final pulumi.Input<String?>? serverName,

  /// ARN used by the service access IAM role for DynamoDB endpoints.
  final pulumi.Input<String?>? serviceAccessRole,

  /// SSL mode to use for the connection. Valid values are `none`, `require`, `verify-ca`, `verify-full`
  final pulumi.Input<String?>? sslMode,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// User name to be used to login to the endpoint database.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateArn': ?certificateArn,
      'databaseName': ?databaseName,
      'elasticsearchSettings':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointElasticsearchSettings,
            Map<String, dynamic>
          >(elasticsearchSettings, (value) => value.toMap()),
      'endpointArn': ?endpointArn,
      'endpointId': ?endpointId,
      'endpointType': ?endpointType,
      'engineName': ?engineName,
      'extraConnectionAttributes': ?extraConnectionAttributes,
      'kafkaSettings':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointKafkaSettings,
            Map<String, dynamic>
          >(kafkaSettings, (value) => value.toMap()),
      'kinesisSettings':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointKinesisSettings,
            Map<String, dynamic>
          >(kinesisSettings, (value) => value.toMap()),
      'kmsKeyArn': ?kmsKeyArn,
      'mongodbSettings':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointMongodbSettings,
            Map<String, dynamic>
          >(mongodbSettings, (value) => value.toMap()),
      'mysqlSettings':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointMysqlSettings,
            Map<String, dynamic>
          >(mysqlSettings, (value) => value.toMap()),
      'oracleSettings':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointOracleSettings,
            Map<String, dynamic>
          >(oracleSettings, (value) => value.toMap()),
      'password': ?password,
      'pauseReplicationTasks': ?pauseReplicationTasks,
      'port': ?port,
      'postgresSettings':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointPostgresSettings,
            Map<String, dynamic>
          >(postgresSettings, (value) => value.toMap()),
      'redisSettings':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointRedisSettings,
            Map<String, dynamic>
          >(redisSettings, (value) => value.toMap()),
      'redshiftSettings':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointRedshiftSettings,
            Map<String, dynamic>
          >(redshiftSettings, (value) => value.toMap()),
      'region': ?region,
      'secretsManagerAccessRoleArn': ?secretsManagerAccessRoleArn,
      'secretsManagerArn': ?secretsManagerArn,
      'serverName': ?serverName,
      'serviceAccessRole': ?serviceAccessRole,
      'sslMode': ?sslMode,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateArn: pulumi.decodeOptionalInput(
        map['certificateArn'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      elasticsearchSettings: pulumi.decodeOptionalObjectInput(
        map['elasticsearchSettings'],
        EndpointElasticsearchSettings.fromMap,
      ),
      endpointArn: pulumi.decodeOptionalInput(
        map['endpointArn'],
        pulumi.decodeString,
      ),
      endpointId: pulumi.decodeOptionalInput(
        map['endpointId'],
        pulumi.decodeString,
      ),
      endpointType: pulumi.decodeOptionalInput(
        map['endpointType'],
        pulumi.decodeString,
      ),
      engineName: pulumi.decodeOptionalInput(
        map['engineName'],
        pulumi.decodeString,
      ),
      extraConnectionAttributes: pulumi.decodeOptionalInput(
        map['extraConnectionAttributes'],
        pulumi.decodeString,
      ),
      kafkaSettings: pulumi.decodeOptionalObjectInput(
        map['kafkaSettings'],
        EndpointKafkaSettings.fromMap,
      ),
      kinesisSettings: pulumi.decodeOptionalObjectInput(
        map['kinesisSettings'],
        EndpointKinesisSettings.fromMap,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      mongodbSettings: pulumi.decodeOptionalObjectInput(
        map['mongodbSettings'],
        EndpointMongodbSettings.fromMap,
      ),
      mysqlSettings: pulumi.decodeOptionalObjectInput(
        map['mysqlSettings'],
        EndpointMysqlSettings.fromMap,
      ),
      oracleSettings: pulumi.decodeOptionalObjectInput(
        map['oracleSettings'],
        EndpointOracleSettings.fromMap,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      pauseReplicationTasks: pulumi.decodeOptionalInput(
        map['pauseReplicationTasks'],
        pulumi.decodeBool,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      postgresSettings: pulumi.decodeOptionalObjectInput(
        map['postgresSettings'],
        EndpointPostgresSettings.fromMap,
      ),
      redisSettings: pulumi.decodeOptionalObjectInput(
        map['redisSettings'],
        EndpointRedisSettings.fromMap,
      ),
      redshiftSettings: pulumi.decodeOptionalObjectInput(
        map['redshiftSettings'],
        EndpointRedshiftSettings.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      secretsManagerAccessRoleArn: pulumi.decodeOptionalInput(
        map['secretsManagerAccessRoleArn'],
        pulumi.decodeString,
      ),
      secretsManagerArn: pulumi.decodeOptionalInput(
        map['secretsManagerArn'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeOptionalInput(
        map['serverName'],
        pulumi.decodeString,
      ),
      serviceAccessRole: pulumi.decodeOptionalInput(
        map['serviceAccessRole'],
        pulumi.decodeString,
      ),
      sslMode: pulumi.decodeOptionalInput(map['sslMode'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
