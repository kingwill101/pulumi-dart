// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_glue_dev_endpoint_dev_endpoint_args_doc}
/// The set of arguments for DevEndpoint.
/// {@endtemplate}
/// {@macro pulumi_glue_dev_endpoint_dev_endpoint_args_doc}
class const DevEndpointArgs({
  /// Map of arguments used to configure the endpoint.
  final pulumi.Input<Map<String, String>?>? arguments,

  /// Path to one or more Java Jars in an S3 bucket that should be loaded in this endpoint.
  final pulumi.Input<String?>? extraJarsS3Path,

  /// Path(s) to one or more Python libraries in an S3 bucket that should be loaded in this endpoint. Multiple values must be complete paths separated by a comma.
  final pulumi.Input<String?>? extraPythonLibsS3Path,

  /// Specifies the versions of Python and Apache Spark to use. Defaults to AWS Glue version 0.9.
  final pulumi.Input<String?>? glueVersion,

  /// Name of this endpoint. It must be unique in your account.
  final pulumi.Input<String?>? name,

  /// Number of AWS Glue Data Processing Units (DPUs) to allocate to this endpoint. Conflicts with `workerType`.
  final pulumi.Input<int?>? numberOfNodes,

  /// Number of workers of a defined worker type that are allocated to this endpoint. This field is available only when you choose worker type G.1X or G.2X.
  final pulumi.Input<int?>? numberOfWorkers,

  /// Public key to be used by this endpoint for authentication.
  final pulumi.Input<String?>? publicKey,

  /// List of public keys to be used by this endpoint for authentication.
  final pulumi.Input<List<String>?>? publicKeys,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// IAM role for this endpoint.
  required final pulumi.Input<String> roleArn,

  /// Name of the Security Configuration structure to be used with this endpoint.
  final pulumi.Input<String?>? securityConfiguration,

  /// Security group IDs for the security groups to be used by this endpoint.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// Subnet ID for the new endpoint to use.
  final pulumi.Input<String?>? subnetId,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Type of predefined worker that is allocated to this endpoint. Accepts a value of Standard, G.1X, or G.2X.
  final pulumi.Input<String?>? workerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arguments': ?arguments,
      'extraJarsS3Path': ?extraJarsS3Path,
      'extraPythonLibsS3Path': ?extraPythonLibsS3Path,
      'glueVersion': ?glueVersion,
      'name': ?name,
      'numberOfNodes': ?numberOfNodes,
      'numberOfWorkers': ?numberOfWorkers,
      'publicKey': ?publicKey,
      'publicKeys': ?publicKeys,
      'region': ?region,
      'roleArn': roleArn,
      'securityConfiguration': ?securityConfiguration,
      'securityGroupIds': ?securityGroupIds,
      'subnetId': ?subnetId,
      'tags': ?tags,
      'workerType': ?workerType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arguments: pulumi.decodeOptionalInput(
        map['arguments'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      extraJarsS3Path: pulumi.decodeOptionalInput(
        map['extraJarsS3Path'],
        pulumi.decodeString,
      ),
      extraPythonLibsS3Path: pulumi.decodeOptionalInput(
        map['extraPythonLibsS3Path'],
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
      publicKey: pulumi.decodeOptionalInput(
        map['publicKey'],
        pulumi.decodeString,
      ),
      publicKeys: pulumi.decodeOptionalInput(
        map['publicKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      securityConfiguration: pulumi.decodeOptionalInput(
        map['securityConfiguration'],
        pulumi.decodeString,
      ),
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workerType: pulumi.decodeOptionalInput(
        map['workerType'],
        pulumi.decodeString,
      ),
    );
  }
}
