// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering HmacKey resources.
class const HmacKeyState({
  /// The access ID of the HMAC Key.
  final pulumi.Input<String?>? accessId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// HMAC secret key material.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? secret,

  /// The email address of the key's associated service account.
  final pulumi.Input<String?>? serviceAccountEmail,

  /// The state of the key. Can be set to one of ACTIVE, INACTIVE.
  /// Default value is `ACTIVE`.
  /// Possible values are: `ACTIVE`, `INACTIVE`.
  final pulumi.Input<String?>? state,

  /// 'The creation time of the HMAC key in RFC 3339 format. '
  final pulumi.Input<String?>? timeCreated,

  /// 'The last modification time of the HMAC key metadata in RFC 3339 format.'
  final pulumi.Input<String?>? updated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessId': ?accessId,
      'deletionPolicy': ?deletionPolicy,
      'project': ?project,
      'secret': ?secret,
      'serviceAccountEmail': ?serviceAccountEmail,
      'state': ?state,
      'timeCreated': ?timeCreated,
      'updated': ?updated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessId: pulumi.decodeOptionalInput(
        map['accessId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeString),
      serviceAccountEmail: pulumi.decodeOptionalInput(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      timeCreated: pulumi.decodeOptionalInput(
        map['timeCreated'],
        pulumi.decodeString,
      ),
      updated: pulumi.decodeOptionalInput(map['updated'], pulumi.decodeString),
    );
  }
}
