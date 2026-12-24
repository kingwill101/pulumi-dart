// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ebs_instance_block_device_response.dart';

/// Definition of InstanceBlockDeviceMapping
class const InstanceBlockDeviceMappingResponse({
  /// &lt;p&gt;The device name (for example, &lt;code&gt;/dev/sdh&lt;/code&gt; or &lt;code&gt;xvdh&lt;/code&gt;).&lt;/p&gt;
  final pulumi.Input<String?>? deviceName,

  /// &lt;p&gt;Parameters used to automatically set up EBS volumes when the instance is launched.&lt;/p&gt;
  final pulumi.Input<EbsInstanceBlockDeviceResponse?>? ebs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceName': ?deviceName,
      'ebs':
          ?pulumi.Input.mapOptionalInputValue<
            EbsInstanceBlockDeviceResponse,
            Map<String, dynamic>
          >(ebs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceName: pulumi.decodeOptionalInput(
        map['deviceName'],
        pulumi.decodeString,
      ),
      ebs: pulumi.decodeOptionalObjectInput(
        map['ebs'],
        EbsInstanceBlockDeviceResponse.fromMap,
      ),
    );
  }
}
