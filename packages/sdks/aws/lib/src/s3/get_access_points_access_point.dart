// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_access_points_access_point_vpc_configuration.dart';

class const GetAccessPointsAccessPoint({
  /// Access point ARN.
  required final pulumi.Input<String> accessPointArn,

  /// Access point alias.
  required final pulumi.Input<String> alias,

  /// Name of the bucket associated with the access points.
  required final pulumi.Input<String> bucket,

  /// AWS account ID associated with the S3 bucket associated with the access point.
  required final pulumi.Input<String> bucketAccountId,

  /// Unique identifier for the access points data source.
  required final pulumi.Input<String> dataSourceId,

  /// Type of the data source that the access points are attached to. To return all access points set this argument to `ALL`.
  required final pulumi.Input<String> dataSourceType,

  /// Name of the access point.
  required final pulumi.Input<String> name,

  /// Whether the access point allows access from the public Internet.
  required final pulumi.Input<String> networkOrigin,

  /// VPC configuration for the access point. See `vpcConfiguration` below.
  required final pulumi.Input<List<GetAccessPointsAccessPointVpcConfiguration>>
  vpcConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPointArn': accessPointArn,
      'alias': alias,
      'bucket': bucket,
      'bucketAccountId': bucketAccountId,
      'dataSourceId': dataSourceId,
      'dataSourceType': dataSourceType,
      'name': name,
      'networkOrigin': networkOrigin,
      'vpcConfigurations':
          pulumi.Input.mapInputValue<
            List<GetAccessPointsAccessPointVpcConfiguration>,
            List<Map<String, dynamic>>
          >(
            vpcConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetAccessPointsAccessPointVpcConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPointArn: pulumi.decodeInput(
        map['accessPointArn'],
        pulumi.decodeString,
      ),
      alias: pulumi.decodeInput(map['alias'], pulumi.decodeString),
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      bucketAccountId: pulumi.decodeInput(
        map['bucketAccountId'],
        pulumi.decodeString,
      ),
      dataSourceId: pulumi.decodeInput(
        map['dataSourceId'],
        pulumi.decodeString,
      ),
      dataSourceType: pulumi.decodeInput(
        map['dataSourceType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkOrigin: pulumi.decodeInput(
        map['networkOrigin'],
        pulumi.decodeString,
      ),
      vpcConfigurations: pulumi.decodeInput(
        map['vpcConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAccessPointsAccessPointVpcConfiguration.fromMap,
        ),
      ),
    );
  }
}
