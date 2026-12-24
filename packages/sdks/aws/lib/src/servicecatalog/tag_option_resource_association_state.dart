// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering TagOptionResourceAssociation resources.
class const TagOptionResourceAssociationState({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the resource.
  final pulumi.Input<String?>? resourceArn,

  /// Creation time of the resource.
  final pulumi.Input<String?>? resourceCreatedTime,

  /// Description of the resource.
  final pulumi.Input<String?>? resourceDescription,

  /// Resource identifier.
  final pulumi.Input<String?>? resourceId,

  /// Description of the resource.
  final pulumi.Input<String?>? resourceName,

  /// Tag Option identifier.
  final pulumi.Input<String?>? tagOptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'resourceArn': ?resourceArn,
      'resourceCreatedTime': ?resourceCreatedTime,
      'resourceDescription': ?resourceDescription,
      'resourceId': ?resourceId,
      'resourceName': ?resourceName,
      'tagOptionId': ?tagOptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceArn: pulumi.decodeOptionalInput(
        map['resourceArn'],
        pulumi.decodeString,
      ),
      resourceCreatedTime: pulumi.decodeOptionalInput(
        map['resourceCreatedTime'],
        pulumi.decodeString,
      ),
      resourceDescription: pulumi.decodeOptionalInput(
        map['resourceDescription'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      tagOptionId: pulumi.decodeOptionalInput(
        map['tagOptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
