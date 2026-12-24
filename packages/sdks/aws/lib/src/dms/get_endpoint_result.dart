// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_endpoint_elasticsearch_setting.dart';
import 'get_endpoint_kafka_setting.dart';
import 'get_endpoint_kinesis_setting.dart';
import 'get_endpoint_mongodb_setting.dart';
import 'get_endpoint_mysql_setting.dart';
import 'get_endpoint_postgres_setting.dart';
import 'get_endpoint_redis_setting.dart';
import 'get_endpoint_redshift_setting.dart';
import 'get_endpoint_s3_setting.dart';

/// Result data returned by getEndpoint.
class const GetEndpointResult({
  final String? certificateArn,
  final String? databaseName,
  final List<GetEndpointElasticsearchSetting>? elasticsearchSettings,
  final String? endpointArn,
  final String? endpointId,
  final String? endpointType,
  final String? engineName,
  final String? extraConnectionAttributes,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetEndpointKafkaSetting>? kafkaSettings,
  final List<GetEndpointKinesisSetting>? kinesisSettings,
  final String? kmsKeyArn,
  final List<GetEndpointMongodbSetting>? mongodbSettings,
  final List<GetEndpointMysqlSetting>? mysqlSettings,
  final String? password,
  final int? port,
  final List<GetEndpointPostgresSetting>? postgresSettings,
  final List<GetEndpointRedisSetting>? redisSettings,
  final List<GetEndpointRedshiftSetting>? redshiftSettings,
  final String? region,
  final List<GetEndpointS3Setting>? s3Settings,
  final String? secretsManagerAccessRoleArn,
  final String? secretsManagerArn,
  final String? serverName,
  final String? serviceAccessRole,
  final String? sslMode,
  final Map<String, String>? tags,
  final String? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateArn': ?certificateArn,
      'databaseName': ?databaseName,
      'elasticsearchSettings': ?switch (elasticsearchSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEndpointElasticsearchSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'endpointArn': ?endpointArn,
      'endpointId': ?endpointId,
      'endpointType': ?endpointType,
      'engineName': ?engineName,
      'extraConnectionAttributes': ?extraConnectionAttributes,
      'id': ?id,
      'kafkaSettings': ?switch (kafkaSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEndpointKafkaSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'kinesisSettings': ?switch (kinesisSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEndpointKinesisSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'kmsKeyArn': ?kmsKeyArn,
      'mongodbSettings': ?switch (mongodbSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEndpointMongodbSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'mysqlSettings': ?switch (mysqlSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEndpointMysqlSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'password': ?password,
      'port': ?port,
      'postgresSettings': ?switch (postgresSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEndpointPostgresSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'redisSettings': ?switch (redisSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEndpointRedisSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'redshiftSettings': ?switch (redshiftSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEndpointRedshiftSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      's3Settings': ?switch (s3Settings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetEndpointS3Setting, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'secretsManagerAccessRoleArn': ?secretsManagerAccessRoleArn,
      'secretsManagerArn': ?secretsManagerArn,
      'serverName': ?serverName,
      'serviceAccessRole': ?serviceAccessRole,
      'sslMode': ?sslMode,
      'tags': ?tags,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateArn: pulumi.decodeOptional(
        map['certificateArn'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptional(
        map['databaseName'],
        pulumi.decodeString,
      ),
      elasticsearchSettings: pulumi.decodeOptional(
        map['elasticsearchSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEndpointElasticsearchSetting.fromMap,
        ),
      ),
      endpointArn: pulumi.decodeOptional(
        map['endpointArn'],
        pulumi.decodeString,
      ),
      endpointId: pulumi.decodeOptional(map['endpointId'], pulumi.decodeString),
      endpointType: pulumi.decodeOptional(
        map['endpointType'],
        pulumi.decodeString,
      ),
      engineName: pulumi.decodeOptional(map['engineName'], pulumi.decodeString),
      extraConnectionAttributes: pulumi.decodeOptional(
        map['extraConnectionAttributes'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kafkaSettings: pulumi.decodeOptional(
        map['kafkaSettings'],
        (value) =>
            pulumi.decodeObjectList(value, GetEndpointKafkaSetting.fromMap),
      ),
      kinesisSettings: pulumi.decodeOptional(
        map['kinesisSettings'],
        (value) =>
            pulumi.decodeObjectList(value, GetEndpointKinesisSetting.fromMap),
      ),
      kmsKeyArn: pulumi.decodeOptional(map['kmsKeyArn'], pulumi.decodeString),
      mongodbSettings: pulumi.decodeOptional(
        map['mongodbSettings'],
        (value) =>
            pulumi.decodeObjectList(value, GetEndpointMongodbSetting.fromMap),
      ),
      mysqlSettings: pulumi.decodeOptional(
        map['mysqlSettings'],
        (value) =>
            pulumi.decodeObjectList(value, GetEndpointMysqlSetting.fromMap),
      ),
      password: pulumi.decodeOptional(map['password'], pulumi.decodeString),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      postgresSettings: pulumi.decodeOptional(
        map['postgresSettings'],
        (value) =>
            pulumi.decodeObjectList(value, GetEndpointPostgresSetting.fromMap),
      ),
      redisSettings: pulumi.decodeOptional(
        map['redisSettings'],
        (value) =>
            pulumi.decodeObjectList(value, GetEndpointRedisSetting.fromMap),
      ),
      redshiftSettings: pulumi.decodeOptional(
        map['redshiftSettings'],
        (value) =>
            pulumi.decodeObjectList(value, GetEndpointRedshiftSetting.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      s3Settings: pulumi.decodeOptional(
        map['s3Settings'],
        (value) => pulumi.decodeObjectList(value, GetEndpointS3Setting.fromMap),
      ),
      secretsManagerAccessRoleArn: pulumi.decodeOptional(
        map['secretsManagerAccessRoleArn'],
        pulumi.decodeString,
      ),
      secretsManagerArn: pulumi.decodeOptional(
        map['secretsManagerArn'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeOptional(map['serverName'], pulumi.decodeString),
      serviceAccessRole: pulumi.decodeOptional(
        map['serviceAccessRole'],
        pulumi.decodeString,
      ),
      sslMode: pulumi.decodeOptional(map['sslMode'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      username: pulumi.decodeOptional(map['username'], pulumi.decodeString),
    );
  }
}
