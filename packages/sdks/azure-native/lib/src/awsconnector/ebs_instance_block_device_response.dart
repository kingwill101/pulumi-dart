// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attachment_status_enum_value_response.dart';

/// Definition of EbsInstanceBlockDevice
class const EbsInstanceBlockDeviceResponse({
  /// &lt;p&gt;The ARN of the Amazon ECS or Fargate task to which the volume is attached.&lt;/p&gt;
  final pulumi.Input<String?>? associatedResource,

  /// &lt;p&gt;The time stamp when the attachment initiated.&lt;/p&gt;
  final pulumi.Input<String?>? attachTime,

  /// &lt;p&gt;Indicates whether the volume is deleted on instance termination.&lt;/p&gt;
  final pulumi.Input<bool?>? deleteOnTermination,

  /// &lt;p&gt;The attachment state.&lt;/p&gt;
  final pulumi.Input<AttachmentStatusEnumValueResponse?>? status,

  /// &lt;p&gt;The ID of the EBS volume.&lt;/p&gt;
  final pulumi.Input<String?>? volumeId,

  /// &lt;p&gt;The ID of the Amazon Web Services account that owns the volume.&lt;/p&gt; &lt;p&gt;This parameter is returned only for volumes that are attached to Fargate tasks.&lt;/p&gt;
  final pulumi.Input<String?>? volumeOwnerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedResource': ?associatedResource,
      'attachTime': ?attachTime,
      'deleteOnTermination': ?deleteOnTermination,
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            AttachmentStatusEnumValueResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
      'volumeId': ?volumeId,
      'volumeOwnerId': ?volumeOwnerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedResource: pulumi.decodeOptionalInput(
        map['associatedResource'],
        pulumi.decodeString,
      ),
      attachTime: pulumi.decodeOptionalInput(
        map['attachTime'],
        pulumi.decodeString,
      ),
      deleteOnTermination: pulumi.decodeOptionalInput(
        map['deleteOnTermination'],
        pulumi.decodeBool,
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        AttachmentStatusEnumValueResponse.fromMap,
      ),
      volumeId: pulumi.decodeOptionalInput(
        map['volumeId'],
        pulumi.decodeString,
      ),
      volumeOwnerId: pulumi.decodeOptionalInput(
        map['volumeOwnerId'],
        pulumi.decodeString,
      ),
    );
  }
}
