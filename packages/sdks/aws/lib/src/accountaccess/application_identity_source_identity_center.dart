// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationIdentitySourceIdentityCenter({
  /// ARN of the IAM Identity Center application created for this account access manager application.
  final pulumi.Input<String?>? applicationArn,

  /// ARN of the IAM Identity Center instance.
  required final pulumi.Input<String> instanceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationArn': ?applicationArn,
      'instanceArn': instanceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationArn: pulumi.decodeOptionalInput(
        map['applicationArn'],
        pulumi.decodeString,
      ),
      instanceArn: pulumi.decodeInput(map['instanceArn'], pulumi.decodeString),
    );
  }
}
