// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_customerinsights_get_profile_args_doc}
/// Arguments for getProfile.
/// {@endtemplate}
/// {@macro pulumi_customerinsights_get_profile_args_doc}
class const GetProfileArgs({
  /// The name of the hub.
  required final pulumi.Input<String> hubName,

  /// Locale of profile to retrieve, default is en-us.
  final pulumi.Input<String?>? localeCode,

  /// The name of the profile.
  required final pulumi.Input<String> profileName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hubName': hubName,
      'localeCode': ?localeCode,
      'profileName': profileName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hubName: pulumi.decodeInput(map['hubName'], pulumi.decodeString),
      localeCode: pulumi.decodeOptionalInput(
        map['localeCode'],
        pulumi.decodeString,
      ),
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
