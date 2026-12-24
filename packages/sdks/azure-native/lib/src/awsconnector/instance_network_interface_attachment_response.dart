// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attachment_status_enum_value_response.dart';
import 'instance_attachment_ena_srd_specification_response.dart';

/// Definition of InstanceNetworkInterfaceAttachment
class const InstanceNetworkInterfaceAttachmentResponse({
  /// &lt;p&gt;The time stamp when the attachment initiated.&lt;/p&gt;
  final pulumi.Input<String?>? attachTime,

  /// &lt;p&gt;The ID of the network interface attachment.&lt;/p&gt;
  final pulumi.Input<String?>? attachmentId,

  /// &lt;p&gt;Indicates whether the network interface is deleted when the instance is terminated.&lt;/p&gt;
  final pulumi.Input<bool?>? deleteOnTermination,

  /// &lt;p&gt;The index of the device on the instance for the network interface attachment.&lt;/p&gt;
  final pulumi.Input<int?>? deviceIndex,

  /// &lt;p&gt;Contains the ENA Express settings for the network interface that's attached to the instance.&lt;/p&gt;
  final pulumi.Input<InstanceAttachmentEnaSrdSpecificationResponse?>?
  enaSrdSpecification,

  /// &lt;p&gt;The index of the network card.&lt;/p&gt;
  final pulumi.Input<int?>? networkCardIndex,

  /// &lt;p&gt;The attachment state.&lt;/p&gt;
  final pulumi.Input<AttachmentStatusEnumValueResponse?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachTime': ?attachTime,
      'attachmentId': ?attachmentId,
      'deleteOnTermination': ?deleteOnTermination,
      'deviceIndex': ?deviceIndex,
      'enaSrdSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceAttachmentEnaSrdSpecificationResponse,
            Map<String, dynamic>
          >(enaSrdSpecification, (value) => value.toMap()),
      'networkCardIndex': ?networkCardIndex,
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            AttachmentStatusEnumValueResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachTime: pulumi.decodeOptionalInput(
        map['attachTime'],
        pulumi.decodeString,
      ),
      attachmentId: pulumi.decodeOptionalInput(
        map['attachmentId'],
        pulumi.decodeString,
      ),
      deleteOnTermination: pulumi.decodeOptionalInput(
        map['deleteOnTermination'],
        pulumi.decodeBool,
      ),
      deviceIndex: pulumi.decodeOptionalInput(
        map['deviceIndex'],
        pulumi.decodeInt,
      ),
      enaSrdSpecification: pulumi.decodeOptionalObjectInput(
        map['enaSrdSpecification'],
        InstanceAttachmentEnaSrdSpecificationResponse.fromMap,
      ),
      networkCardIndex: pulumi.decodeOptionalInput(
        map['networkCardIndex'],
        pulumi.decodeInt,
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        AttachmentStatusEnumValueResponse.fromMap,
      ),
    );
  }
}
