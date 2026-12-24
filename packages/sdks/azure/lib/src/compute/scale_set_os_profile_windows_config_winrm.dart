// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScaleSetOsProfileWindowsConfigWinrm({
  /// Specifies URL of the certificate with which new Virtual Machines is provisioned.
  final pulumi.Input<String?>? certificateUrl,

  /// Specifies the protocol of listener
  required final pulumi.Input<String> protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateUrl': ?certificateUrl,
      'protocol': protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateUrl: pulumi.decodeOptionalInput(
        map['certificateUrl'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
    );
  }
}
