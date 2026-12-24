// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_firebase_apple_app_apple_app_args_doc}
/// The set of arguments for AppleApp.
/// {@endtemplate}
/// {@macro pulumi_firebase_apple_app_apple_app_args_doc}
class const AppleAppArgs({
  /// The globally unique, Google-assigned identifier (UID) for the Firebase API key associated with the AppleApp.
  /// If apiKeyId is not set during creation, then Firebase automatically associates an apiKeyId with the AppleApp.
  /// This auto-associated key may be an existing valid key or, if no valid key exists, a new one will be provisioned.
  final pulumi.Input<String?>? apiKeyId,

  /// The automatically generated Apple ID assigned to the Apple app by Apple in the Apple App Store.
  final pulumi.Input<String?>? appStoreId,

  /// The canonical bundle ID of the Apple app as it would appear in the Apple AppStore.
  required final pulumi.Input<String> bundleId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The user-assigned display name of the App.
  required final pulumi.Input<String> displayName,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The Apple Developer Team ID associated with the App in the App Store.
  final pulumi.Input<String?>? teamId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKeyId': ?apiKeyId,
      'appStoreId': ?appStoreId,
      'bundleId': bundleId,
      'deletionPolicy': ?deletionPolicy,
      'displayName': displayName,
      'project': ?project,
      'teamId': ?teamId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKeyId: pulumi.decodeOptionalInput(
        map['apiKeyId'],
        pulumi.decodeString,
      ),
      appStoreId: pulumi.decodeOptionalInput(
        map['appStoreId'],
        pulumi.decodeString,
      ),
      bundleId: pulumi.decodeInput(map['bundleId'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      teamId: pulumi.decodeOptionalInput(map['teamId'], pulumi.decodeString),
    );
  }
}
