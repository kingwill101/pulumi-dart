// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScaleSetOsProfile({
  /// Specifies the administrator password to use for all the instances of virtual machines in a scale set.
  final pulumi.Input<String?>? adminPassword,

  /// Specifies the administrator account name to use for all the instances of virtual machines in the scale set.
  required final pulumi.Input<String> adminUsername,

  /// Specifies the computer name prefix for all of the virtual machines in the scale set. Computer name prefixes must be 1 to 9 characters long for windows images and 1 - 58 for Linux. Changing this forces a new resource to be created.
  required final pulumi.Input<String> computerNamePrefix,

  /// Specifies custom data to supply to the machine. On Linux-based systems, this can be used as a cloud-init script. On other systems, this will be copied as a file on disk. Internally, this provider will base64 encode this value before sending it to the API. The maximum length of the binary array is 65535 bytes.
  final pulumi.Input<String?>? customData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminPassword': ?adminPassword,
      'adminUsername': adminUsername,
      'computerNamePrefix': computerNamePrefix,
      'customData': ?customData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminPassword: pulumi.decodeOptionalInput(
        map['adminPassword'],
        pulumi.decodeString,
      ),
      adminUsername: pulumi.decodeInput(
        map['adminUsername'],
        pulumi.decodeString,
      ),
      computerNamePrefix: pulumi.decodeInput(
        map['computerNamePrefix'],
        pulumi.decodeString,
      ),
      customData: pulumi.decodeOptionalInput(
        map['customData'],
        pulumi.decodeString,
      ),
    );
  }
}
