// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Dc access security code
class const DcAccessSecurityCodeResponse({
  /// Forward Dc access security code.
  final pulumi.Input<String?>? forwardDCAccessCode,

  /// Reverse Dc access security code.
  final pulumi.Input<String?>? reverseDCAccessCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'forwardDCAccessCode': ?forwardDCAccessCode,
      'reverseDCAccessCode': ?reverseDCAccessCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forwardDCAccessCode: pulumi.decodeOptionalInput(
        map['forwardDCAccessCode'],
        pulumi.decodeString,
      ),
      reverseDCAccessCode: pulumi.decodeOptionalInput(
        map['reverseDCAccessCode'],
        pulumi.decodeString,
      ),
    );
  }
}
