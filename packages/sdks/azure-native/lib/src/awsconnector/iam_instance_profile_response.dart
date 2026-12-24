// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of IamInstanceProfile
class const IamInstanceProfileResponse({
  /// &lt;p&gt;The Amazon Resource Name (ARN) of the instance profile.&lt;/p&gt;
  final pulumi.Input<String?>? arn,

  /// &lt;p&gt;The ID of the instance profile.&lt;/p&gt;
  final pulumi.Input<String?>? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'arn': ?arn, 'id': ?id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
    );
  }
}
