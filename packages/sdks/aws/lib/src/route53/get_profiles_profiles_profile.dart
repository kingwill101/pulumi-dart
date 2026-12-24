// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetProfilesProfilesProfile({
  /// ARN of the Profile.
  required final pulumi.Input<String> arn,

  /// ID of the Profile.
  required final pulumi.Input<String> id,

  /// Name of the Profile.
  required final pulumi.Input<String> name,

  /// Share status of the Profile. Valid values [AWS docs](https://docs.aws.amazon.com/Route53/latest/APIReference/API_route53profiles_Profile.html)
  required final pulumi.Input<String> shareStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'id': id,
      'name': name,
      'shareStatus': shareStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      shareStatus: pulumi.decodeInput(map['shareStatus'], pulumi.decodeString),
    );
  }
}
