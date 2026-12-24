// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iot_certificate_certificate_args_doc}
/// The set of arguments for Certificate.
/// {@endtemplate}
/// {@macro pulumi_iot_certificate_certificate_args_doc}
class const CertificateArgs({
  /// The Base-64 representation of the X509 leaf certificate .cer file or just a .pem file content.
  required final pulumi.Input<String> certificateContent,

  /// The name of the IoTHub that this certificate will be attached to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> iothubName,

  /// Is the certificate verified? Defaults to `false`.
  final pulumi.Input<bool?>? isVerified,

  /// Specifies the name of the IotHub Certificate resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group under which the IotHub Certificate resource has to be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateContent': certificateContent,
      'iothubName': iothubName,
      'isVerified': ?isVerified,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateContent: pulumi.decodeInput(
        map['certificateContent'],
        pulumi.decodeString,
      ),
      iothubName: pulumi.decodeInput(map['iothubName'], pulumi.decodeString),
      isVerified: pulumi.decodeOptionalInput(
        map['isVerified'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
