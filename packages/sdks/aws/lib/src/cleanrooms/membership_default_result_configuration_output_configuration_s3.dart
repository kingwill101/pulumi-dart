// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MembershipDefaultResultConfigurationOutputConfigurationS3({
  required final pulumi.Input<String> bucket,
  final pulumi.Input<String?>? keyPrefix,
  required final pulumi.Input<String> resultFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'keyPrefix': ?keyPrefix,
      'resultFormat': resultFormat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      keyPrefix: pulumi.decodeOptionalInput(
        map['keyPrefix'],
        pulumi.decodeString,
      ),
      resultFormat: pulumi.decodeInput(
        map['resultFormat'],
        pulumi.decodeString,
      ),
    );
  }
}
