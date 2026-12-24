// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering UserStore resources.
class const UserStoreState({
  /// The resource name of the default license config assigned to users created in
  /// this user store. Format:
  /// `projects/{project}/locations/{location}/licenseConfigs/{license_config}`.
  /// If `enableLicenseAutoRegister` is true, new users will automatically
  /// register under the default subscription.
  /// If the default license config doesn't have remaining license seats left,
  /// new users will not be assigned with license.
  final pulumi.Input<String?>? defaultLicenseConfig,

  /// Whether to enable automatic license update for users with expired licenses
  /// in this user store. If enabled, users with expired licenses will
  /// automatically be updated to the default subscription if there are
  /// remaining license seats.
  final pulumi.Input<bool?>? enableExpiredLicenseAutoUpdate,

  /// Whether to enable automatic license registration for new users created in
  /// this user store. If enabled, new users will automatically register under
  /// the default subscription.
  final pulumi.Input<bool?>? enableLicenseAutoRegister,

  /// The geographic location where the data store should reside. The value can
  /// only be one of "global", "us" and "eu".
  final pulumi.Input<String?>? location,

  /// The unique full resource name of the user store. Values are of the format
  /// `projects/{project}/locations/{location}/userStores/{user_store_id}`.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The ID of the user store. Currently only accepts "defaultUserStore".
  final pulumi.Input<String?>? userStoreId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultLicenseConfig': ?defaultLicenseConfig,
      'enableExpiredLicenseAutoUpdate': ?enableExpiredLicenseAutoUpdate,
      'enableLicenseAutoRegister': ?enableLicenseAutoRegister,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'userStoreId': ?userStoreId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultLicenseConfig: pulumi.decodeOptionalInput(
        map['defaultLicenseConfig'],
        pulumi.decodeString,
      ),
      enableExpiredLicenseAutoUpdate: pulumi.decodeOptionalInput(
        map['enableExpiredLicenseAutoUpdate'],
        pulumi.decodeBool,
      ),
      enableLicenseAutoRegister: pulumi.decodeOptionalInput(
        map['enableLicenseAutoRegister'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      userStoreId: pulumi.decodeOptionalInput(
        map['userStoreId'],
        pulumi.decodeString,
      ),
    );
  }
}
