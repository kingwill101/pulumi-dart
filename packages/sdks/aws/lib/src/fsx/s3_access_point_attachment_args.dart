// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 's3_access_point_attachment_ontap_configuration.dart';
import 's3_access_point_attachment_openzfs_configuration.dart';
import 's3_access_point_attachment_s3_access_point.dart';
import 's3_access_point_attachment_timeouts.dart';

/// {@template pulumi_fsx_s3_access_point_attachment_s3_access_point_attachment_args_doc}
/// The set of arguments for S3AccessPointAttachment.
/// {@endtemplate}
/// {@macro pulumi_fsx_s3_access_point_attachment_s3_access_point_attachment_args_doc}
class S3AccessPointAttachmentArgs {
  /// Name of the S3 access point.
  final pulumi.Input<String?>? name;
  /// Configuration to use when creating and attaching an S3 access point to an FSx for NetApp ONTAP volume. Exactly one of `ontapConfiguration` or `openzfsConfiguration` must be specified. See `ontapConfiguration` Block for details.
  final pulumi.Input<S3AccessPointAttachmentOntapConfiguration?>? ontapConfiguration;
  /// Configuration to use when creating and attaching an S3 access point to an FSx for OpenZFS volume. Exactly one of `ontapConfiguration` or `openzfsConfiguration` must be specified. See `openzfsConfiguration` Block for details.
  final pulumi.Input<S3AccessPointAttachmentOpenzfsConfiguration?>? openzfsConfiguration;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region;
  /// S3 access point configuration. See `s3AccessPoint` Block for details.
  final pulumi.Input<S3AccessPointAttachmentS3AccessPoint?>? s3AccessPoint;
  final pulumi.Input<S3AccessPointAttachmentTimeouts?>? timeouts;
  /// Type of S3 access point. Valid values: `ONTAP`, `OPENZFS`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String> type;

  /// Creates a new [S3AccessPointAttachmentArgs].
  /// [name] Name of the S3 access point.
  /// [ontapConfiguration] Configuration to use when creating and attaching an S3 access point to an FSx for NetApp ONTAP volume. Exactly one of `ontapConfiguration` or `openzfsConfiguration` must be specified. See `ontapConfiguration` Block for details.
  /// [openzfsConfiguration] Configuration to use when creating and attaching an S3 access point to an FSx for OpenZFS volume. Exactly one of `ontapConfiguration` or `openzfsConfiguration` must be specified. See `openzfsConfiguration` Block for details.
  /// [region] Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  /// [s3AccessPoint] S3 access point configuration. See `s3AccessPoint` Block for details.
  /// [timeouts] Optional.
  /// [type] Type of S3 access point. Valid values: `ONTAP`, `OPENZFS`.
  const S3AccessPointAttachmentArgs({
    this.name,
    this.ontapConfiguration,
    this.openzfsConfiguration,
    this.region,
    this.s3AccessPoint,
    this.timeouts,
    required this.type,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'ontapConfiguration': ?pulumi.Input.mapOptionalInputValue<S3AccessPointAttachmentOntapConfiguration, Map<String, dynamic>>(ontapConfiguration, (value) => value.toMap()),
      'openzfsConfiguration': ?pulumi.Input.mapOptionalInputValue<S3AccessPointAttachmentOpenzfsConfiguration, Map<String, dynamic>>(openzfsConfiguration, (value) => value.toMap()),
      'region': ?region,
      's3AccessPoint': ?pulumi.Input.mapOptionalInputValue<S3AccessPointAttachmentS3AccessPoint, Map<String, dynamic>>(s3AccessPoint, (value) => value.toMap()),
      'timeouts': ?pulumi.Input.mapOptionalInputValue<S3AccessPointAttachmentTimeouts, Map<String, dynamic>>(timeouts, (value) => value.toMap()),
      'type': type,
    };
  }

  factory S3AccessPointAttachmentArgs.fromMap(Map<String, dynamic> map) {
    return S3AccessPointAttachmentArgs(
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      ontapConfiguration: (() { final guardedValue = map['ontapConfiguration']; if (guardedValue == null) return null; return pulumi.Input.fromValue(S3AccessPointAttachmentOntapConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      openzfsConfiguration: (() { final guardedValue = map['openzfsConfiguration']; if (guardedValue == null) return null; return pulumi.Input.fromValue(S3AccessPointAttachmentOpenzfsConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      s3AccessPoint: (() { final guardedValue = map['s3AccessPoint']; if (guardedValue == null) return null; return pulumi.Input.fromValue(S3AccessPointAttachmentS3AccessPoint.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      timeouts: (() { final guardedValue = map['timeouts']; if (guardedValue == null) return null; return pulumi.Input.fromValue(S3AccessPointAttachmentTimeouts.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      type: pulumi.Input.fromValue(map['type'] as String),
    );
  }
}
