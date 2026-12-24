// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering IotHubCertificate resources.
class const IotHubCertificateState({
  /// The Base-64 representation of the X509 leaf certificate .cer file or just a .pem file content.
  final pulumi.Input<String?>? certificateContent,

  /// The name of the IoT Device Provisioning Service that this certificate will be attached to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? iotDpsName,

  /// Specifies if the certificate is created in verified state. Defaults to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? isVerified,

  /// Specifies the name of the Iot Device Provisioning Service Certificate resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group under which the Iot Device Provisioning Service Certificate resource has to be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateContent': ?certificateContent,
      'iotDpsName': ?iotDpsName,
      'isVerified': ?isVerified,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateContent: pulumi.decodeOptionalInput(
        map['certificateContent'],
        pulumi.decodeString,
      ),
      iotDpsName: pulumi.decodeOptionalInput(
        map['iotDpsName'],
        pulumi.decodeString,
      ),
      isVerified: pulumi.decodeOptionalInput(
        map['isVerified'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
