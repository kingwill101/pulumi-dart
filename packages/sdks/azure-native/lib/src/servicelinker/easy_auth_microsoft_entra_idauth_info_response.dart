// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication info when authType is EasyAuth Microsoft Entra ID
class const EasyAuthMicrosoftEntraIDAuthInfoResponse({
  /// Optional. Indicates how to configure authentication. If optInAllAuth, service linker configures authentication such as enabling identity on source resource and granting RBAC roles. If optOutAllAuth, opt out authentication setup. Default is optInAllAuth.
  final pulumi.Input<String?>? authMode,

  /// The authentication type.
  /// Expected value is 'easyAuthMicrosoftEntraID'.
  required final pulumi.Input<String> authType,

  /// Application clientId for EasyAuth Microsoft Entra ID.
  final pulumi.Input<String?>? clientId,

  /// Indicates whether to clean up previous operation when Linker is updating or deleting
  final pulumi.Input<String?>? deleteOrUpdateBehavior,

  /// Application Secret for EasyAuth Microsoft Entra ID.
  final pulumi.Input<String?>? secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authMode': ?authMode,
      'authType': authType,
      'clientId': ?clientId,
      'deleteOrUpdateBehavior': ?deleteOrUpdateBehavior,
      'secret': ?secret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authMode: pulumi.decodeOptionalInput(
        map['authMode'],
        pulumi.decodeString,
      ),
      authType: pulumi.decodeInput(map['authType'], pulumi.decodeString),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      deleteOrUpdateBehavior: pulumi.decodeOptionalInput(
        map['deleteOrUpdateBehavior'],
        pulumi.decodeString,
      ),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeString),
    );
  }
}
