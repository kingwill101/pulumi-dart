// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_source_dynamodb_config.dart';
import 'data_source_elasticsearch_config.dart';
import 'data_source_event_bridge_config.dart';
import 'data_source_http_config.dart';
import 'data_source_lambda_config.dart';
import 'data_source_opensearchservice_config.dart';
import 'data_source_relational_database_config.dart';

/// Input properties used for looking up and filtering DataSource resources.
class const DataSourceState({
  /// API ID for the GraphQL API for the data source.
  final pulumi.Input<String?>? apiId,

  /// ARN
  final pulumi.Input<String?>? arn,

  /// Description of the data source.
  final pulumi.Input<String?>? description,

  /// DynamoDB settings. See `dynamodbConfig` Block for details.
  final pulumi.Input<DataSourceDynamodbConfig?>? dynamodbConfig,

  /// Amazon Elasticsearch settings. See `elasticsearchConfig` Block for details.
  final pulumi.Input<DataSourceElasticsearchConfig?>? elasticsearchConfig,

  /// AWS EventBridge settings. See `eventBridgeConfig` Block for details.
  final pulumi.Input<DataSourceEventBridgeConfig?>? eventBridgeConfig,

  /// HTTP settings. See `httpConfig` Block for details.
  final pulumi.Input<DataSourceHttpConfig?>? httpConfig,

  /// AWS Lambda settings. See `lambdaConfig` Block for details.
  final pulumi.Input<DataSourceLambdaConfig?>? lambdaConfig,

  /// User-supplied name for the data source.
  final pulumi.Input<String?>? name,

  /// Amazon OpenSearch Service settings. See `opensearchserviceConfig` Block for details.
  final pulumi.Input<DataSourceOpensearchserviceConfig?>?
  opensearchserviceConfig,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// AWS RDS settings. See `relationalDatabaseConfig` Block for details.
  final pulumi.Input<DataSourceRelationalDatabaseConfig?>?
  relationalDatabaseConfig,

  /// IAM service role ARN for the data source. Required if `type` is specified as `AWS_LAMBDA`, `AMAZON_DYNAMODB`, `AMAZON_ELASTICSEARCH`, `AMAZON_EVENTBRIDGE`, or `AMAZON_OPENSEARCH_SERVICE`.
  final pulumi.Input<String?>? serviceRoleArn,

  /// Type of the Data Source. Valid values: `AWS_LAMBDA`, `AMAZON_DYNAMODB`, `AMAZON_ELASTICSEARCH`, `HTTP`, `NONE`, `RELATIONAL_DATABASE`, `AMAZON_EVENTBRIDGE`, `AMAZON_OPENSEARCH_SERVICE`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': ?apiId,
      'arn': ?arn,
      'description': ?description,
      'dynamodbConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceDynamodbConfig,
            Map<String, dynamic>
          >(dynamodbConfig, (value) => value.toMap()),
      'elasticsearchConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceElasticsearchConfig,
            Map<String, dynamic>
          >(elasticsearchConfig, (value) => value.toMap()),
      'eventBridgeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceEventBridgeConfig,
            Map<String, dynamic>
          >(eventBridgeConfig, (value) => value.toMap()),
      'httpConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceHttpConfig,
            Map<String, dynamic>
          >(httpConfig, (value) => value.toMap()),
      'lambdaConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceLambdaConfig,
            Map<String, dynamic>
          >(lambdaConfig, (value) => value.toMap()),
      'name': ?name,
      'opensearchserviceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceOpensearchserviceConfig,
            Map<String, dynamic>
          >(opensearchserviceConfig, (value) => value.toMap()),
      'region': ?region,
      'relationalDatabaseConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceRelationalDatabaseConfig,
            Map<String, dynamic>
          >(relationalDatabaseConfig, (value) => value.toMap()),
      'serviceRoleArn': ?serviceRoleArn,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeOptionalInput(map['apiId'], pulumi.decodeString),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      dynamodbConfig: pulumi.decodeOptionalObjectInput(
        map['dynamodbConfig'],
        DataSourceDynamodbConfig.fromMap,
      ),
      elasticsearchConfig: pulumi.decodeOptionalObjectInput(
        map['elasticsearchConfig'],
        DataSourceElasticsearchConfig.fromMap,
      ),
      eventBridgeConfig: pulumi.decodeOptionalObjectInput(
        map['eventBridgeConfig'],
        DataSourceEventBridgeConfig.fromMap,
      ),
      httpConfig: pulumi.decodeOptionalObjectInput(
        map['httpConfig'],
        DataSourceHttpConfig.fromMap,
      ),
      lambdaConfig: pulumi.decodeOptionalObjectInput(
        map['lambdaConfig'],
        DataSourceLambdaConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      opensearchserviceConfig: pulumi.decodeOptionalObjectInput(
        map['opensearchserviceConfig'],
        DataSourceOpensearchserviceConfig.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      relationalDatabaseConfig: pulumi.decodeOptionalObjectInput(
        map['relationalDatabaseConfig'],
        DataSourceRelationalDatabaseConfig.fromMap,
      ),
      serviceRoleArn: pulumi.decodeOptionalInput(
        map['serviceRoleArn'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
