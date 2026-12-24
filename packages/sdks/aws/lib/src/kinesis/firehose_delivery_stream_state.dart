// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firehose_delivery_stream_elasticsearch_configuration.dart';
import 'firehose_delivery_stream_extended_s3_configuration.dart';
import 'firehose_delivery_stream_http_endpoint_configuration.dart';
import 'firehose_delivery_stream_iceberg_configuration.dart';
import 'firehose_delivery_stream_kinesis_source_configuration.dart';
import 'firehose_delivery_stream_msk_source_configuration.dart';
import 'firehose_delivery_stream_opensearch_configuration.dart';
import 'firehose_delivery_stream_opensearchserverless_configuration.dart';
import 'firehose_delivery_stream_redshift_configuration.dart';
import 'firehose_delivery_stream_server_side_encryption.dart';
import 'firehose_delivery_stream_snowflake_configuration.dart';
import 'firehose_delivery_stream_splunk_configuration.dart';

/// Input properties used for looking up and filtering FirehoseDeliveryStream resources.
class const FirehoseDeliveryStreamState({
  /// ARN specifying the Stream
  final pulumi.Input<String?>? arn,

  /// Destination where the data is delivered. The only options are `s3` (Deprecated, use `extendedS3` instead), `extendedS3`, `redshift`, `elasticsearch`, `splunk`, `httpEndpoint`, `opensearch`, `opensearchserverless` and `snowflake`.
  final pulumi.Input<String?>? destination,

  /// Identifier of the destination for the delivery stream.
  final pulumi.Input<String?>? destinationId,

  /// Configuration options when `destination` is `elasticsearch`. See `elasticsearchConfiguration` block below for details.
  final pulumi.Input<FirehoseDeliveryStreamElasticsearchConfiguration?>?
  elasticsearchConfiguration,

  /// Enhanced configuration options for the s3 destination. See `extendedS3Configuration` block below for details.
  final pulumi.Input<FirehoseDeliveryStreamExtendedS3Configuration?>?
  extendedS3Configuration,

  /// Configuration options when `destination` is `httpEndpoint`. Requires the user to also specify an `s3Configuration` block.  See `httpEndpointConfiguration` block below for details.
  final pulumi.Input<FirehoseDeliveryStreamHttpEndpointConfiguration?>?
  httpEndpointConfiguration,

  /// Configuration options when `destination` is `iceberg`. See `icebergConfiguration` block below for details.
  final pulumi.Input<FirehoseDeliveryStreamIcebergConfiguration?>?
  icebergConfiguration,

  /// Stream and role ARNs for a Kinesis data stream used as the source for a delivery stream. See `kinesisSourceConfiguration` block below for details.
  final pulumi.Input<FirehoseDeliveryStreamKinesisSourceConfiguration?>?
  kinesisSourceConfiguration,

  /// Configuration for the Amazon MSK cluster to be used as the source for a delivery stream. See `mskSourceConfiguration` block below for details.
  final pulumi.Input<FirehoseDeliveryStreamMskSourceConfiguration?>?
  mskSourceConfiguration,

  /// Name to identify the stream. This is unique to the AWS account and region the Stream is created in. When using for WAF logging, name must be prefixed with `aws-waf-logs-`. See [AWS Documentation](https://docs.aws.amazon.com/waf/latest/developerguide/waf-policies.html#waf-policies-logging-config) for more details.
  final pulumi.Input<String?>? name,

  /// Configuration options when `destination` is `opensearch`. See `opensearchConfiguration` block below for details.
  final pulumi.Input<FirehoseDeliveryStreamOpensearchConfiguration?>?
  opensearchConfiguration,

  /// Configuration options when `destination` is `opensearchserverless`. See `opensearchserverlessConfiguration` block below for details.
  final pulumi.Input<FirehoseDeliveryStreamOpensearchserverlessConfiguration?>?
  opensearchserverlessConfiguration,

  /// Configuration options when `destination` is `redshift`. Requires the user to also specify an `s3Configuration` block. See `redshiftConfiguration` block below for details.
  final pulumi.Input<FirehoseDeliveryStreamRedshiftConfiguration?>?
  redshiftConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Encrypt at rest options. See `serverSideEncryption` block below for details.
  final pulumi.Input<FirehoseDeliveryStreamServerSideEncryption?>?
  serverSideEncryption,

  /// Configuration options when `destination` is `snowflake`. See `snowflakeConfiguration` block below for details.
  final pulumi.Input<FirehoseDeliveryStreamSnowflakeConfiguration?>?
  snowflakeConfiguration,

  /// Configuration options when `destination` is `splunk`. See `splunkConfiguration` block below for details.
  final pulumi.Input<FirehoseDeliveryStreamSplunkConfiguration?>?
  splunkConfiguration,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Version identifier of the delivery stream.
  ///
  /// &gt; **NOTE:** Server-side encryption should not be enabled when a kinesis stream is configured as the source of the firehose delivery stream.
  final pulumi.Input<String?>? versionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'destination': ?destination,
      'destinationId': ?destinationId,
      'elasticsearchConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamElasticsearchConfiguration,
            Map<String, dynamic>
          >(elasticsearchConfiguration, (value) => value.toMap()),
      'extendedS3Configuration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamExtendedS3Configuration,
            Map<String, dynamic>
          >(extendedS3Configuration, (value) => value.toMap()),
      'httpEndpointConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamHttpEndpointConfiguration,
            Map<String, dynamic>
          >(httpEndpointConfiguration, (value) => value.toMap()),
      'icebergConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamIcebergConfiguration,
            Map<String, dynamic>
          >(icebergConfiguration, (value) => value.toMap()),
      'kinesisSourceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamKinesisSourceConfiguration,
            Map<String, dynamic>
          >(kinesisSourceConfiguration, (value) => value.toMap()),
      'mskSourceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamMskSourceConfiguration,
            Map<String, dynamic>
          >(mskSourceConfiguration, (value) => value.toMap()),
      'name': ?name,
      'opensearchConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamOpensearchConfiguration,
            Map<String, dynamic>
          >(opensearchConfiguration, (value) => value.toMap()),
      'opensearchserverlessConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamOpensearchserverlessConfiguration,
            Map<String, dynamic>
          >(opensearchserverlessConfiguration, (value) => value.toMap()),
      'redshiftConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamRedshiftConfiguration,
            Map<String, dynamic>
          >(redshiftConfiguration, (value) => value.toMap()),
      'region': ?region,
      'serverSideEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamServerSideEncryption,
            Map<String, dynamic>
          >(serverSideEncryption, (value) => value.toMap()),
      'snowflakeConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamSnowflakeConfiguration,
            Map<String, dynamic>
          >(snowflakeConfiguration, (value) => value.toMap()),
      'splunkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamSplunkConfiguration,
            Map<String, dynamic>
          >(splunkConfiguration, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'versionId': ?versionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      destination: pulumi.decodeOptionalInput(
        map['destination'],
        pulumi.decodeString,
      ),
      destinationId: pulumi.decodeOptionalInput(
        map['destinationId'],
        pulumi.decodeString,
      ),
      elasticsearchConfiguration: pulumi.decodeOptionalObjectInput(
        map['elasticsearchConfiguration'],
        FirehoseDeliveryStreamElasticsearchConfiguration.fromMap,
      ),
      extendedS3Configuration: pulumi.decodeOptionalObjectInput(
        map['extendedS3Configuration'],
        FirehoseDeliveryStreamExtendedS3Configuration.fromMap,
      ),
      httpEndpointConfiguration: pulumi.decodeOptionalObjectInput(
        map['httpEndpointConfiguration'],
        FirehoseDeliveryStreamHttpEndpointConfiguration.fromMap,
      ),
      icebergConfiguration: pulumi.decodeOptionalObjectInput(
        map['icebergConfiguration'],
        FirehoseDeliveryStreamIcebergConfiguration.fromMap,
      ),
      kinesisSourceConfiguration: pulumi.decodeOptionalObjectInput(
        map['kinesisSourceConfiguration'],
        FirehoseDeliveryStreamKinesisSourceConfiguration.fromMap,
      ),
      mskSourceConfiguration: pulumi.decodeOptionalObjectInput(
        map['mskSourceConfiguration'],
        FirehoseDeliveryStreamMskSourceConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      opensearchConfiguration: pulumi.decodeOptionalObjectInput(
        map['opensearchConfiguration'],
        FirehoseDeliveryStreamOpensearchConfiguration.fromMap,
      ),
      opensearchserverlessConfiguration: pulumi.decodeOptionalObjectInput(
        map['opensearchserverlessConfiguration'],
        FirehoseDeliveryStreamOpensearchserverlessConfiguration.fromMap,
      ),
      redshiftConfiguration: pulumi.decodeOptionalObjectInput(
        map['redshiftConfiguration'],
        FirehoseDeliveryStreamRedshiftConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serverSideEncryption: pulumi.decodeOptionalObjectInput(
        map['serverSideEncryption'],
        FirehoseDeliveryStreamServerSideEncryption.fromMap,
      ),
      snowflakeConfiguration: pulumi.decodeOptionalObjectInput(
        map['snowflakeConfiguration'],
        FirehoseDeliveryStreamSnowflakeConfiguration.fromMap,
      ),
      splunkConfiguration: pulumi.decodeOptionalObjectInput(
        map['splunkConfiguration'],
        FirehoseDeliveryStreamSplunkConfiguration.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      versionId: pulumi.decodeOptionalInput(
        map['versionId'],
        pulumi.decodeString,
      ),
    );
  }
}
