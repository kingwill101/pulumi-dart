// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redshift_logging_logging_args_doc}
/// The set of arguments for Logging.
/// {@endtemplate}
/// {@macro pulumi_redshift_logging_logging_args_doc}
class const LoggingArgs({
  /// Name of an existing S3 bucket where the log files are to be stored. Required when `logDestinationType` is `s3`. Must be in the same region as the cluster and the cluster must have read bucket and put object permissions. For more information on the permissions required for the bucket, please read the AWS [documentation](http://docs.aws.amazon.com/redshift/latest/mgmt/db-auditing.html#db-auditing-enable-logging)
  final pulumi.Input<String?>? bucketName,

  /// Identifier of the source cluster.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> clusterIdentifier,

  /// Log destination type. Valid values are `s3` and `cloudwatch`.
  final pulumi.Input<String?>? logDestinationType,

  /// Collection of exported log types. Required when `logDestinationType` is `cloudwatch`. Valid values are `connectionlog`, `useractivitylog`, and `userlog`.
  final pulumi.Input<List<String>?>? logExports,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Prefix applied to the log file names.
  final pulumi.Input<String?>? s3KeyPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': ?bucketName,
      'clusterIdentifier': clusterIdentifier,
      'logDestinationType': ?logDestinationType,
      'logExports': ?logExports,
      'region': ?region,
      's3KeyPrefix': ?s3KeyPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeOptionalInput(
        map['bucketName'],
        pulumi.decodeString,
      ),
      clusterIdentifier: pulumi.decodeInput(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      logDestinationType: pulumi.decodeOptionalInput(
        map['logDestinationType'],
        pulumi.decodeString,
      ),
      logExports: pulumi.decodeOptionalInput(
        map['logExports'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      s3KeyPrefix: pulumi.decodeOptionalInput(
        map['s3KeyPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
