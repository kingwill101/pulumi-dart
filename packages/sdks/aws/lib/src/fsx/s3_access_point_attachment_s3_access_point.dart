// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 's3_access_point_attachment_s3_access_point_vpc_configuration.dart';

class const S3AccessPointAttachmentS3AccessPoint({
  /// Access policy associated with the S3 access point configuration.
  final pulumi.Input<String?>? policy,

  /// Amazon S3 restricts access to the S3 access point to requests made from the specified VPC. See `vpcConfiguration` Block for details.
  final pulumi.Input<S3AccessPointAttachmentS3AccessPointVpcConfiguration?>?
  vpcConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policy': ?policy,
      'vpcConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            S3AccessPointAttachmentS3AccessPointVpcConfiguration,
            Map<String, dynamic>
          >(vpcConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
      vpcConfiguration: pulumi.decodeOptionalObjectInput(
        map['vpcConfiguration'],
        S3AccessPointAttachmentS3AccessPointVpcConfiguration.fromMap,
      ),
    );
  }
}
