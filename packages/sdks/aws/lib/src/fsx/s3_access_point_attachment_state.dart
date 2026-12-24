// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 's3_access_point_attachment_ontap_configuration.dart';
import 's3_access_point_attachment_openzfs_configuration.dart';
import 's3_access_point_attachment_s3_access_point.dart';
import 's3_access_point_attachment_timeouts.dart';

/// Input properties used for looking up and filtering S3AccessPointAttachment resources.
class const S3AccessPointAttachmentState({
  /// Name of the S3 access point.
  final pulumi.Input<String?>? name,

  /// Configuration to use when creating and attaching an S3 access point to an FSx for NetApp ONTAP volume. Exactly one of `ontapConfiguration` or `openzfsConfiguration` must be specified. See `ontapConfiguration` Block for details.
  final pulumi.Input<S3AccessPointAttachmentOntapConfiguration?>?
  ontapConfiguration,

  /// Configuration to use when creating and attaching an S3 access point to an FSx for OpenZFS volume. Exactly one of `ontapConfiguration` or `openzfsConfiguration` must be specified. See `openzfsConfiguration` Block for details.
  final pulumi.Input<S3AccessPointAttachmentOpenzfsConfiguration?>?
  openzfsConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// S3 access point configuration. See `s3AccessPoint` Block for details.
  final pulumi.Input<S3AccessPointAttachmentS3AccessPoint?>? s3AccessPoint,

  /// S3 access point's alias.
  final pulumi.Input<String?>? s3AccessPointAlias,

  /// S3 access point's ARN.
  final pulumi.Input<String?>? s3AccessPointArn,
  final pulumi.Input<S3AccessPointAttachmentTimeouts?>? timeouts,

  /// Type of S3 access point. Valid values: `ONTAP`, `OPENZFS`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'ontapConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            S3AccessPointAttachmentOntapConfiguration,
            Map<String, dynamic>
          >(ontapConfiguration, (value) => value.toMap()),
      'openzfsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            S3AccessPointAttachmentOpenzfsConfiguration,
            Map<String, dynamic>
          >(openzfsConfiguration, (value) => value.toMap()),
      'region': ?region,
      's3AccessPoint':
          ?pulumi.Input.mapOptionalInputValue<
            S3AccessPointAttachmentS3AccessPoint,
            Map<String, dynamic>
          >(s3AccessPoint, (value) => value.toMap()),
      's3AccessPointAlias': ?s3AccessPointAlias,
      's3AccessPointArn': ?s3AccessPointArn,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            S3AccessPointAttachmentTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ontapConfiguration: pulumi.decodeOptionalObjectInput(
        map['ontapConfiguration'],
        S3AccessPointAttachmentOntapConfiguration.fromMap,
      ),
      openzfsConfiguration: pulumi.decodeOptionalObjectInput(
        map['openzfsConfiguration'],
        S3AccessPointAttachmentOpenzfsConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      s3AccessPoint: pulumi.decodeOptionalObjectInput(
        map['s3AccessPoint'],
        S3AccessPointAttachmentS3AccessPoint.fromMap,
      ),
      s3AccessPointAlias: pulumi.decodeOptionalInput(
        map['s3AccessPointAlias'],
        pulumi.decodeString,
      ),
      s3AccessPointArn: pulumi.decodeOptionalInput(
        map['s3AccessPointArn'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        S3AccessPointAttachmentTimeouts.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
