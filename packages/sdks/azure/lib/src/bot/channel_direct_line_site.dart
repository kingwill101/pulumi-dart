// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelDirectLineSite({
  /// Enables/Disables this site. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Is the endpoint parameters enabled for this site?
  final pulumi.Input<bool?>? endpointParametersEnabled,

  /// Enables additional security measures for this site, see [Enhanced Directline Authentication Features](https://blog.botframework.com/2018/09/25/enhanced-direct-line-authentication-features). Disabled by default.
  final pulumi.Input<bool?>? enhancedAuthenticationEnabled,

  /// Id for the site
  final pulumi.Input<String?>? id,

  /// Primary key for accessing this site
  final pulumi.Input<String?>? key,

  /// Secondary key for accessing this site
  final pulumi.Input<String?>? key2,

  /// The name of the site
  required final pulumi.Input<String> name,

  /// Is the storage site enabled for detailed logging? Defaults to `true`.
  final pulumi.Input<bool?>? storageEnabled,

  /// This field is required when `isSecureSiteEnabled` is enabled. Determines which origins can establish a Directline conversation for this site.
  final pulumi.Input<List<String>?>? trustedOrigins,

  /// Is the user upload enabled for this site? Defaults to `true`.
  final pulumi.Input<bool?>? userUploadEnabled,

  /// Enables v1 of the Directline protocol for this site. Defaults to `true`.
  final pulumi.Input<bool?>? v1Allowed,

  /// Enables v3 of the Directline protocol for this site. Defaults to `true`.
  final pulumi.Input<bool?>? v3Allowed,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'endpointParametersEnabled': ?endpointParametersEnabled,
      'enhancedAuthenticationEnabled': ?enhancedAuthenticationEnabled,
      'id': ?id,
      'key': ?key,
      'key2': ?key2,
      'name': name,
      'storageEnabled': ?storageEnabled,
      'trustedOrigins': ?trustedOrigins,
      'userUploadEnabled': ?userUploadEnabled,
      'v1Allowed': ?v1Allowed,
      'v3Allowed': ?v3Allowed,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      endpointParametersEnabled: pulumi.decodeOptionalInput(
        map['endpointParametersEnabled'],
        pulumi.decodeBool,
      ),
      enhancedAuthenticationEnabled: pulumi.decodeOptionalInput(
        map['enhancedAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      key2: pulumi.decodeOptionalInput(map['key2'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      storageEnabled: pulumi.decodeOptionalInput(
        map['storageEnabled'],
        pulumi.decodeBool,
      ),
      trustedOrigins: pulumi.decodeOptionalInput(
        map['trustedOrigins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userUploadEnabled: pulumi.decodeOptionalInput(
        map['userUploadEnabled'],
        pulumi.decodeBool,
      ),
      v1Allowed: pulumi.decodeOptionalInput(
        map['v1Allowed'],
        pulumi.decodeBool,
      ),
      v3Allowed: pulumi.decodeOptionalInput(
        map['v3Allowed'],
        pulumi.decodeBool,
      ),
    );
  }
}
