// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_identitytoolkit_admin_v2_allow_by_default.dart';
import 'google_cloud_identitytoolkit_admin_v2_allowlist_only.dart';

/// Configures the regions where users are allowed to send verification SMS for the project or tenant. This is based on the calling code of the destination phone number.
class const GoogleCloudIdentitytoolkitAdminV2SmsRegionConfig({
  /// A policy of allowing SMS to every region by default and adding disallowed regions to a disallow list.
  final pulumi.Input<GoogleCloudIdentitytoolkitAdminV2AllowByDefault?>?
  allowByDefault,

  /// A policy of only allowing regions by explicitly adding them to an allowlist.
  final pulumi.Input<GoogleCloudIdentitytoolkitAdminV2AllowlistOnly?>?
  allowlistOnly,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowByDefault':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIdentitytoolkitAdminV2AllowByDefault,
            Map<String, dynamic>
          >(allowByDefault, (value) => value.toMap()),
      'allowlistOnly':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIdentitytoolkitAdminV2AllowlistOnly,
            Map<String, dynamic>
          >(allowlistOnly, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowByDefault: pulumi.decodeOptionalObjectInput(
        map['allowByDefault'],
        GoogleCloudIdentitytoolkitAdminV2AllowByDefault.fromMap,
      ),
      allowlistOnly: pulumi.decodeOptionalObjectInput(
        map['allowlistOnly'],
        GoogleCloudIdentitytoolkitAdminV2AllowlistOnly.fromMap,
      ),
    );
  }
}
