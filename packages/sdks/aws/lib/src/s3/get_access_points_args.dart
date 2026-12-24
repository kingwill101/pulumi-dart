// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_s3_control_get_access_points_get_access_points_args_doc}
/// Arguments for getAccessPoints.
/// {@endtemplate}
/// {@macro pulumi_s3_control_get_access_points_get_access_points_args_doc}
class const GetAccessPointsArgs({
  /// AWS account ID for the account that owns the specified access points. If omitted, defaults to the caller's account ID.
  final pulumi.Input<String?>? accountId,

  /// Name of the bucket associated with the access points.
  final pulumi.Input<String?>? bucket,

  /// Unique identifier for the access points data source.
  final pulumi.Input<String?>? dataSourceId,

  /// Type of the data source that the access points are attached to. To return all access points set this argument to `ALL`.
  final pulumi.Input<String?>? dataSourceType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'bucket': ?bucket,
      'dataSourceId': ?dataSourceId,
      'dataSourceType': ?dataSourceType,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      dataSourceId: pulumi.decodeOptionalInput(
        map['dataSourceId'],
        pulumi.decodeString,
      ),
      dataSourceType: pulumi.decodeOptionalInput(
        map['dataSourceType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
