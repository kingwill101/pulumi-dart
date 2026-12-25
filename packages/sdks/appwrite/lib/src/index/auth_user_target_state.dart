import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AuthUserTarget resources.
class const AuthUserTargetState({
  /// The target ID. Generated when not set. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? authUserTargetId,

  /// The target creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// Whether a push provider has reported the device token as expired. Changing the identifier clears it.
  final pulumi.Input<bool?>? expired,

  /// Where messages are sent: an email address for `email`, a phone number in E.164 format for `sms`, or a device token for `push`. Must be unique across the project, including the email addresses and phone numbers of its users.
  final pulumi.Input<String?>? identifier,

  /// A label for the target, such as the device a push token belongs to. Removing it forces a new resource to be created, because Appwrite cannot clear it.
  final pulumi.Input<String?>? name,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The ID of the messaging provider to send through, which must be of the same type as the target. When not set, Appwrite uses the project's first provider of that type. Removing it forces a new resource to be created, because Appwrite cannot clear it.
  final pulumi.Input<String?>? providerId,

  /// The kind of target: `email`, `sms` or `push`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? providerType,

  /// The target last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,

  /// The ID of the user the target belongs to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authUserTargetId': ?authUserTargetId,
      'createdAt': ?createdAt,
      'expired': ?expired,
      'identifier': ?identifier,
      'name': ?name,
      'projectId': ?projectId,
      'providerId': ?providerId,
      'providerType': ?providerType,
      'updatedAt': ?updatedAt,
      'userId': ?userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authUserTargetId: pulumi.decodeOptionalInput(
        map['authUserTargetId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      expired: pulumi.decodeOptionalInput(map['expired'], pulumi.decodeBool),
      identifier: pulumi.decodeOptionalInput(
        map['identifier'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      providerId: pulumi.decodeOptionalInput(
        map['providerId'],
        pulumi.decodeString,
      ),
      providerType: pulumi.decodeOptionalInput(
        map['providerType'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
    );
  }
}
