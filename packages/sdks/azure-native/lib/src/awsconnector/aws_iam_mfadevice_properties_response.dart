// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of awsIamMFADevice
class const AwsIamMFADevicePropertiesResponse({
  /// &lt;p&gt;The date when the MFA device was enabled for the user.&lt;/p&gt;
  final pulumi.Input<String?>? enableDate,

  /// &lt;p&gt;The serial number that uniquely identifies the MFA device. For virtual MFA devices, the serial number is the device ARN.&lt;/p&gt;
  final pulumi.Input<String?>? serialNumber,

  /// &lt;p&gt;The user with whom the MFA device is associated.&lt;/p&gt;
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableDate': ?enableDate,
      'serialNumber': ?serialNumber,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableDate: pulumi.decodeOptionalInput(
        map['enableDate'],
        pulumi.decodeString,
      ),
      serialNumber: pulumi.decodeOptionalInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
