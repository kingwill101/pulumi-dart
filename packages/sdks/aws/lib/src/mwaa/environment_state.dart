// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_last_updated.dart';
import 'environment_logging_configuration.dart';
import 'environment_network_configuration.dart';

/// Input properties used for looking up and filtering Environment resources.
class const EnvironmentState({
  /// Airflow override options. Check the [Official documentation](https://docs.aws.amazon.com/mwaa/latest/userguide/configuring-env-variables.html#configuring-env-variables-reference) for all possible configuration options.
  final pulumi.Input<Map<String, String>?>? airflowConfigurationOptions,

  /// Airflow version of your environment, will be set by default to the latest version that MWAA supports. Changing to a new major version forces a new resource unless the current version is `2.11.0` or later, in which case the environment is upgraded in place. See [Changing the Apache Airflow version](https://docs.aws.amazon.com/mwaa/latest/userguide/upgrading-environment.html).
  final pulumi.Input<String?>? airflowVersion,

  /// ARN of the MWAA Environment.
  final pulumi.Input<String?>? arn,

  /// Date and time the environment was last updated.
  final pulumi.Input<String?>? createdAt,

  /// Relative path to the DAG folder on your Amazon S3 storage bucket. For example, dags. For more information, see [Importing DAGs on Amazon MWAA](https://docs.aws.amazon.com/mwaa/latest/userguide/configuring-dag-import.html).
  final pulumi.Input<String?>? dagS3Path,

  /// VPC endpoint for the environment's Amazon RDS database.
  final pulumi.Input<String?>? databaseVpcEndpointService,

  /// Whether the VPC endpoints configured for the environment are created and managed by the customer or by AWS. If set to `SERVICE`, Amazon MWAA will create and manage the required VPC endpoints in your VPC. If set to `CUSTOMER`, you must create, and manage, the VPC endpoints for your VPC. Defaults to `SERVICE` if not set.
  final pulumi.Input<String?>? endpointManagement,

  /// Environment class for the cluster. Possible options are `mw1.micro`, `mw1.small`, `mw1.medium`, `mw1.large`. Will be set by default to `mw1.small`. Please check the [AWS Pricing](https://aws.amazon.com/de/managed-workflows-for-apache-airflow/pricing/) for more information about the environment classes.
  final pulumi.Input<String?>? environmentClass,

  /// ARN of the task execution role that the Amazon MWAA and its environment can assume. Check the [official AWS documentation](https://docs.aws.amazon.com/mwaa/latest/userguide/mwaa-create-role.html) for the detailed role specification.
  final pulumi.Input<String?>? executionRoleArn,

  /// ARN of your KMS key that you want to use for encryption. Will be set to the ARN of the managed KMS key `aws/airflow` by default. Please check the [Official Documentation](https://docs.aws.amazon.com/mwaa/latest/userguide/custom-keys-certs.html) for more information.
  final pulumi.Input<String?>? kmsKey,

  /// Information about the last update of the environment. See `lastUpdated` Block for details.
  final pulumi.Input<List<EnvironmentLastUpdated>?>? lastUpdateds,

  /// Apache Airflow logs you want to send to Amazon CloudWatch Logs. See `loggingConfiguration` Block for details.
  final pulumi.Input<EnvironmentLoggingConfiguration?>? loggingConfiguration,

  /// Maximum number of web servers that you want to run in your environment. Value need to be between `2` and `5` if `environmentClass` is not `mw1.micro`, `1` otherwise.
  final pulumi.Input<int?>? maxWebservers,

  /// Maximum number of workers that can be automatically scaled up. Value need to be between `1` and `25`. Will be `10` by default.
  final pulumi.Input<int?>? maxWorkers,

  /// Minimum number of web servers that you want to run in your environment. Value need to be between `2` and `5` if `environmentClass` is not `mw1.micro`, `1` otherwise.
  final pulumi.Input<int?>? minWebservers,

  /// Minimum number of workers that you want to run in your environment. Will be `1` by default.
  final pulumi.Input<int?>? minWorkers,

  /// Name of the Apache Airflow Environment.
  final pulumi.Input<String?>? name,

  /// Network configuration for your Apache Airflow Environment. This includes two private subnets as well as security groups for the Airflow environment. Each subnet requires internet connection, otherwise the deployment will fail. See `networkConfiguration` Block for details.
  final pulumi.Input<EnvironmentNetworkConfiguration?>? networkConfiguration,

  /// Version of the plugins.zip file you want to use.
  final pulumi.Input<String?>? pluginsS3ObjectVersion,

  /// Relative path to the plugins.zip file on your Amazon S3 storage bucket. For example, plugins.zip. If a relative path is provided in the request, then pluginsS3ObjectVersion is required. For more information, see [Importing DAGs on Amazon MWAA](https://docs.aws.amazon.com/mwaa/latest/userguide/configuring-dag-import.html).
  final pulumi.Input<String?>? pluginsS3Path,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Version of the requirements.txt file you want to use.
  final pulumi.Input<String?>? requirementsS3ObjectVersion,

  /// Relative path to the requirements.txt file on your Amazon S3 storage bucket. For example, requirements.txt. If a relative path is provided in the request, then requirementsS3ObjectVersion is required. For more information, see [Importing DAGs on Amazon MWAA](https://docs.aws.amazon.com/mwaa/latest/userguide/configuring-dag-import.html).
  final pulumi.Input<String?>? requirementsS3Path,

  /// Number of schedulers that you want to run in your environment. v2.0.2 and above accepts `2` - `5`, default `2`. v1.10.12 accepts `1`.
  final pulumi.Input<int?>? schedulers,

  /// Service Role ARN of the Amazon MWAA Environment.
  final pulumi.Input<String?>? serviceRoleArn,

  /// ARN of your Amazon S3 storage bucket. For example, arn:aws:s3:::airflow-mybucketname.
  final pulumi.Input<String?>? sourceBucketArn,

  /// Version of the startup shell script you want to use. You must specify the version ID that Amazon S3 assigns to the file every time you update the script.
  final pulumi.Input<String?>? startupScriptS3ObjectVersion,

  /// Relative path to the script hosted in your bucket. The script runs as your environment starts before starting the Apache Airflow process. Use this script to install dependencies, modify configuration options, and set environment variables. See [Using a startup script](https://docs.aws.amazon.com/mwaa/latest/userguide/using-startup-script.html). Supported for environment versions 2.x and later.
  final pulumi.Input<String?>? startupScriptS3Path,

  /// Status of the last update.
  final pulumi.Input<String?>? status,

  /// Map of resource tags to associate with the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Whether the webserver should be accessible over the internet or via your specified VPC. Possible options: `PRIVATE_ONLY` (default), `PUBLIC_ONLY` and `PUBLIC_AND_PRIVATE`.
  final pulumi.Input<String?>? webserverAccessMode,

  /// Webserver URL of the MWAA Environment.
  final pulumi.Input<String?>? webserverUrl,

  /// VPC endpoint for the environment's web server.
  final pulumi.Input<String?>? webserverVpcEndpointService,

  /// Start date for the weekly maintenance window.
  final pulumi.Input<String?>? weeklyMaintenanceWindowStart,

  /// Worker replacement strategy. Valid values: `FORCED`, `GRACEFUL`.
  final pulumi.Input<String?>? workerReplacementStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'airflowConfigurationOptions': ?airflowConfigurationOptions,
      'airflowVersion': ?airflowVersion,
      'arn': ?arn,
      'createdAt': ?createdAt,
      'dagS3Path': ?dagS3Path,
      'databaseVpcEndpointService': ?databaseVpcEndpointService,
      'endpointManagement': ?endpointManagement,
      'environmentClass': ?environmentClass,
      'executionRoleArn': ?executionRoleArn,
      'kmsKey': ?kmsKey,
      'lastUpdateds':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentLastUpdated>,
            List<Map<String, dynamic>>
          >(
            lastUpdateds,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentLastUpdated,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loggingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentLoggingConfiguration,
            Map<String, dynamic>
          >(loggingConfiguration, (value) => value.toMap()),
      'maxWebservers': ?maxWebservers,
      'maxWorkers': ?maxWorkers,
      'minWebservers': ?minWebservers,
      'minWorkers': ?minWorkers,
      'name': ?name,
      'networkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentNetworkConfiguration,
            Map<String, dynamic>
          >(networkConfiguration, (value) => value.toMap()),
      'pluginsS3ObjectVersion': ?pluginsS3ObjectVersion,
      'pluginsS3Path': ?pluginsS3Path,
      'region': ?region,
      'requirementsS3ObjectVersion': ?requirementsS3ObjectVersion,
      'requirementsS3Path': ?requirementsS3Path,
      'schedulers': ?schedulers,
      'serviceRoleArn': ?serviceRoleArn,
      'sourceBucketArn': ?sourceBucketArn,
      'startupScriptS3ObjectVersion': ?startupScriptS3ObjectVersion,
      'startupScriptS3Path': ?startupScriptS3Path,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'webserverAccessMode': ?webserverAccessMode,
      'webserverUrl': ?webserverUrl,
      'webserverVpcEndpointService': ?webserverVpcEndpointService,
      'weeklyMaintenanceWindowStart': ?weeklyMaintenanceWindowStart,
      'workerReplacementStrategy': ?workerReplacementStrategy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      airflowConfigurationOptions: pulumi.decodeOptionalInput(
        map['airflowConfigurationOptions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      airflowVersion: pulumi.decodeOptionalInput(
        map['airflowVersion'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      dagS3Path: pulumi.decodeOptionalInput(
        map['dagS3Path'],
        pulumi.decodeString,
      ),
      databaseVpcEndpointService: pulumi.decodeOptionalInput(
        map['databaseVpcEndpointService'],
        pulumi.decodeString,
      ),
      endpointManagement: pulumi.decodeOptionalInput(
        map['endpointManagement'],
        pulumi.decodeString,
      ),
      environmentClass: pulumi.decodeOptionalInput(
        map['environmentClass'],
        pulumi.decodeString,
      ),
      executionRoleArn: pulumi.decodeOptionalInput(
        map['executionRoleArn'],
        pulumi.decodeString,
      ),
      kmsKey: pulumi.decodeOptionalInput(map['kmsKey'], pulumi.decodeString),
      lastUpdateds: pulumi.decodeOptionalInput(
        map['lastUpdateds'],
        (value) =>
            pulumi.decodeObjectList(value, EnvironmentLastUpdated.fromMap),
      ),
      loggingConfiguration: pulumi.decodeOptionalObjectInput(
        map['loggingConfiguration'],
        EnvironmentLoggingConfiguration.fromMap,
      ),
      maxWebservers: pulumi.decodeOptionalInput(
        map['maxWebservers'],
        pulumi.decodeInt,
      ),
      maxWorkers: pulumi.decodeOptionalInput(
        map['maxWorkers'],
        pulumi.decodeInt,
      ),
      minWebservers: pulumi.decodeOptionalInput(
        map['minWebservers'],
        pulumi.decodeInt,
      ),
      minWorkers: pulumi.decodeOptionalInput(
        map['minWorkers'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkConfiguration: pulumi.decodeOptionalObjectInput(
        map['networkConfiguration'],
        EnvironmentNetworkConfiguration.fromMap,
      ),
      pluginsS3ObjectVersion: pulumi.decodeOptionalInput(
        map['pluginsS3ObjectVersion'],
        pulumi.decodeString,
      ),
      pluginsS3Path: pulumi.decodeOptionalInput(
        map['pluginsS3Path'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      requirementsS3ObjectVersion: pulumi.decodeOptionalInput(
        map['requirementsS3ObjectVersion'],
        pulumi.decodeString,
      ),
      requirementsS3Path: pulumi.decodeOptionalInput(
        map['requirementsS3Path'],
        pulumi.decodeString,
      ),
      schedulers: pulumi.decodeOptionalInput(
        map['schedulers'],
        pulumi.decodeInt,
      ),
      serviceRoleArn: pulumi.decodeOptionalInput(
        map['serviceRoleArn'],
        pulumi.decodeString,
      ),
      sourceBucketArn: pulumi.decodeOptionalInput(
        map['sourceBucketArn'],
        pulumi.decodeString,
      ),
      startupScriptS3ObjectVersion: pulumi.decodeOptionalInput(
        map['startupScriptS3ObjectVersion'],
        pulumi.decodeString,
      ),
      startupScriptS3Path: pulumi.decodeOptionalInput(
        map['startupScriptS3Path'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      webserverAccessMode: pulumi.decodeOptionalInput(
        map['webserverAccessMode'],
        pulumi.decodeString,
      ),
      webserverUrl: pulumi.decodeOptionalInput(
        map['webserverUrl'],
        pulumi.decodeString,
      ),
      webserverVpcEndpointService: pulumi.decodeOptionalInput(
        map['webserverVpcEndpointService'],
        pulumi.decodeString,
      ),
      weeklyMaintenanceWindowStart: pulumi.decodeOptionalInput(
        map['weeklyMaintenanceWindowStart'],
        pulumi.decodeString,
      ),
      workerReplacementStrategy: pulumi.decodeOptionalInput(
        map['workerReplacementStrategy'],
        pulumi.decodeString,
      ),
    );
  }
}
