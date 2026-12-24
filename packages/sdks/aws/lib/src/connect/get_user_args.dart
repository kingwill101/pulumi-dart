// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_connect_get_user_get_user_args_doc}
/// Arguments for getUser.
/// {@endtemplate}
/// {@macro pulumi_connect_get_user_get_user_args_doc}
class const GetUserArgs({
  /// Reference to the hosting Amazon Connect Instance
  required final pulumi.Input<String> instanceId,

  /// Returns information on a specific User by name
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the User.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Returns information on a specific User by User ID
  ///
  /// &gt; **NOTE:** `instanceId` and one of either `name` or `userId` is required.
  final pulumi.Input<String?>? userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceId': instanceId,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'userId': ?userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
    );
  }
}
