// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DevEndpoint resources.
class const DevEndpointState({
  /// Map of arguments used to configure the endpoint.
  final pulumi.Input<Map<String, String>?>? arguments,

  /// ARN of the endpoint.
  final pulumi.Input<String?>? arn,

  /// AWS availability zone where this endpoint is located.
  final pulumi.Input<String?>? availabilityZone,

  /// Path to one or more Java Jars in an S3 bucket that should be loaded in this endpoint.
  final pulumi.Input<String?>? extraJarsS3Path,

  /// Path(s) to one or more Python libraries in an S3 bucket that should be loaded in this endpoint. Multiple values must be complete paths separated by a comma.
  final pulumi.Input<String?>? extraPythonLibsS3Path,

  /// Reason for a current failure in this endpoint.
  final pulumi.Input<String?>? failureReason,

  /// Specifies the versions of Python and Apache Spark to use. Defaults to AWS Glue version 0.9.
  final pulumi.Input<String?>? glueVersion,

  /// Name of this endpoint. It must be unique in your account.
  final pulumi.Input<String?>? name,

  /// Number of AWS Glue Data Processing Units (DPUs) to allocate to this endpoint. Conflicts with `workerType`.
  final pulumi.Input<int?>? numberOfNodes,

  /// Number of workers of a defined worker type that are allocated to this endpoint. This field is available only when you choose worker type G.1X or G.2X.
  final pulumi.Input<int?>? numberOfWorkers,

  /// Private IP address to access the endpoint within a VPC, if this endpoint is created within one.
  final pulumi.Input<String?>? privateAddress,

  /// Public IP address used by this endpoint. The PublicAddress field is present only when you create a non-VPC endpoint.
  final pulumi.Input<String?>? publicAddress,

  /// Public key to be used by this endpoint for authentication.
  final pulumi.Input<String?>? publicKey,

  /// List of public keys to be used by this endpoint for authentication.
  final pulumi.Input<List<String>?>? publicKeys,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// IAM role for this endpoint.
  final pulumi.Input<String?>? roleArn,

  /// Name of the Security Configuration structure to be used with this endpoint.
  final pulumi.Input<String?>? securityConfiguration,

  /// Security group IDs for the security groups to be used by this endpoint.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// Current status of this endpoint.
  final pulumi.Input<String?>? status,

  /// Subnet ID for the new endpoint to use.
  final pulumi.Input<String?>? subnetId,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// ID of the VPC used by this endpoint.
  final pulumi.Input<String?>? vpcId,

  /// Type of predefined worker that is allocated to this endpoint. Accepts a value of Standard, G.1X, or G.2X.
  final pulumi.Input<String?>? workerType,

  /// YARN endpoint address used by this endpoint.
  final pulumi.Input<String?>? yarnEndpointAddress,

  /// Apache Zeppelin port for the remote Apache Spark interpreter.
  final pulumi.Input<int?>? zeppelinRemoteSparkInterpreterPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arguments': ?arguments,
      'arn': ?arn,
      'availabilityZone': ?availabilityZone,
      'extraJarsS3Path': ?extraJarsS3Path,
      'extraPythonLibsS3Path': ?extraPythonLibsS3Path,
      'failureReason': ?failureReason,
      'glueVersion': ?glueVersion,
      'name': ?name,
      'numberOfNodes': ?numberOfNodes,
      'numberOfWorkers': ?numberOfWorkers,
      'privateAddress': ?privateAddress,
      'publicAddress': ?publicAddress,
      'publicKey': ?publicKey,
      'publicKeys': ?publicKeys,
      'region': ?region,
      'roleArn': ?roleArn,
      'securityConfiguration': ?securityConfiguration,
      'securityGroupIds': ?securityGroupIds,
      'status': ?status,
      'subnetId': ?subnetId,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vpcId': ?vpcId,
      'workerType': ?workerType,
      'yarnEndpointAddress': ?yarnEndpointAddress,
      'zeppelinRemoteSparkInterpreterPort': ?zeppelinRemoteSparkInterpreterPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arguments: pulumi.decodeOptionalInput(
        map['arguments'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      extraJarsS3Path: pulumi.decodeOptionalInput(
        map['extraJarsS3Path'],
        pulumi.decodeString,
      ),
      extraPythonLibsS3Path: pulumi.decodeOptionalInput(
        map['extraPythonLibsS3Path'],
        pulumi.decodeString,
      ),
      failureReason: pulumi.decodeOptionalInput(
        map['failureReason'],
        pulumi.decodeString,
      ),
      glueVersion: pulumi.decodeOptionalInput(
        map['glueVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      numberOfNodes: pulumi.decodeOptionalInput(
        map['numberOfNodes'],
        pulumi.decodeInt,
      ),
      numberOfWorkers: pulumi.decodeOptionalInput(
        map['numberOfWorkers'],
        pulumi.decodeInt,
      ),
      privateAddress: pulumi.decodeOptionalInput(
        map['privateAddress'],
        pulumi.decodeString,
      ),
      publicAddress: pulumi.decodeOptionalInput(
        map['publicAddress'],
        pulumi.decodeString,
      ),
      publicKey: pulumi.decodeOptionalInput(
        map['publicKey'],
        pulumi.decodeString,
      ),
      publicKeys: pulumi.decodeOptionalInput(
        map['publicKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      securityConfiguration: pulumi.decodeOptionalInput(
        map['securityConfiguration'],
        pulumi.decodeString,
      ),
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
      workerType: pulumi.decodeOptionalInput(
        map['workerType'],
        pulumi.decodeString,
      ),
      yarnEndpointAddress: pulumi.decodeOptionalInput(
        map['yarnEndpointAddress'],
        pulumi.decodeString,
      ),
      zeppelinRemoteSparkInterpreterPort: pulumi.decodeOptionalInput(
        map['zeppelinRemoteSparkInterpreterPort'],
        pulumi.decodeInt,
      ),
    );
  }
}
