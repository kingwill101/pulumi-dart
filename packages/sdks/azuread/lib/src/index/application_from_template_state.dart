// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ApplicationFromTemplate resources.
class const ApplicationFromTemplateState({
  /// The resource ID for the application.
  final pulumi.Input<String?>? applicationId,

  /// The object ID for the application.
  final pulumi.Input<String?>? applicationObjectId,

  /// The display name for the application.
  final pulumi.Input<String?>? displayName,

  /// The resource ID for the service principal.
  final pulumi.Input<String?>? servicePrincipalId,

  /// The object ID for the service principal.
  final pulumi.Input<String?>? servicePrincipalObjectId,

  /// Unique ID for a templated application in the Azure AD App Gallery, from which to create the application. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? templateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'applicationObjectId': ?applicationObjectId,
      'displayName': ?displayName,
      'servicePrincipalId': ?servicePrincipalId,
      'servicePrincipalObjectId': ?servicePrincipalObjectId,
      'templateId': ?templateId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      applicationObjectId: pulumi.decodeOptionalInput(
        map['applicationObjectId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      servicePrincipalId: pulumi.decodeOptionalInput(
        map['servicePrincipalId'],
        pulumi.decodeString,
      ),
      servicePrincipalObjectId: pulumi.decodeOptionalInput(
        map['servicePrincipalObjectId'],
        pulumi.decodeString,
      ),
      templateId: pulumi.decodeOptionalInput(
        map['templateId'],
        pulumi.decodeString,
      ),
    );
  }
}
