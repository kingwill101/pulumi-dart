// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateDeploymentPropertiesLock({
  /// The compartment id.
  final pulumi.Input<String?>? compartmentId,

  /// The date and time that the GoldengateDeployment was created.
  final pulumi.Input<String?>? createTime,

  /// The message.
  final pulumi.Input<String?>? message,

  /// The related resource id.
  final pulumi.Input<String?>? relatedResourceId,

  /// The type of lock.
  /// Possible values:
  /// FULL
  /// DELETE
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compartmentId': ?compartmentId,
      'createTime': ?createTime,
      'message': ?message,
      'relatedResourceId': ?relatedResourceId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compartmentId: pulumi.decodeOptionalInput(
        map['compartmentId'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      relatedResourceId: pulumi.decodeOptionalInput(
        map['relatedResourceId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
