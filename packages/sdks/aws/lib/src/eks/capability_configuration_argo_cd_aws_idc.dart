// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CapabilityConfigurationArgoCdAwsIdc({
  /// ARN of the IAM Identity Center instance.
  required final pulumi.Input<String> idcInstanceArn,
  final pulumi.Input<String?>? idcManagedApplicationArn,

  /// Region of the IAM Identity Center instance.
  final pulumi.Input<String?>? idcRegion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idcInstanceArn': idcInstanceArn,
      'idcManagedApplicationArn': ?idcManagedApplicationArn,
      'idcRegion': ?idcRegion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idcInstanceArn: pulumi.decodeInput(
        map['idcInstanceArn'],
        pulumi.decodeString,
      ),
      idcManagedApplicationArn: pulumi.decodeOptionalInput(
        map['idcManagedApplicationArn'],
        pulumi.decodeString,
      ),
      idcRegion: pulumi.decodeOptionalInput(
        map['idcRegion'],
        pulumi.decodeString,
      ),
    );
  }
}
