// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A site for the Direct Line channel
class DirectLineSiteResponse {
  /// DirectLine application id
  final pulumi.Input<String?>? appId;

  /// Entity Tag
  final pulumi.Input<String?>? eTag;

  /// Whether this site is enabled for block user upload.
  final pulumi.Input<bool?>? isBlockUserUploadEnabled;

  /// Whether this site is disabled detailed logging for
  final pulumi.Input<bool?>? isDetailedLoggingEnabled;

  /// Whether this site is enabled for DirectLine channel
  final pulumi.Input<bool> isEnabled;

  /// Whether this site is EndpointParameters enabled for channel
  final pulumi.Input<bool?>? isEndpointParametersEnabled;

  /// Whether this no-storage site is disabled detailed logging for
  final pulumi.Input<bool?>? isNoStorageEnabled;

  /// Whether this site is enabled for authentication with Bot Framework.
  final pulumi.Input<bool?>? isSecureSiteEnabled;

  /// Whether this site is token enabled for channel
  final pulumi.Input<bool> isTokenEnabled;

  /// Whether this site is enabled for Bot Framework V1 protocol.
  final pulumi.Input<bool?>? isV1Enabled;

  /// Whether this site is enabled for Bot Framework V3 protocol.
  final pulumi.Input<bool?>? isV3Enabled;

  /// Whether this site is enabled for Webchat Speech
  final pulumi.Input<bool?>? isWebChatSpeechEnabled;

  /// Whether this site is enabled for preview versions of Webchat
  final pulumi.Input<bool?>? isWebchatPreviewEnabled;

  /// Primary key. Value only returned through POST to the action Channel List API, otherwise empty.
  final pulumi.Input<String> key;

  /// Secondary key. Value only returned through POST to the action Channel List API, otherwise empty.
  final pulumi.Input<String> key2;

  /// Site Id
  final pulumi.Input<String> siteId;

  /// Site name
  final pulumi.Input<String> siteName;

  /// Tenant Id
  final pulumi.Input<String?>? tenantId;

  /// List of Trusted Origin URLs for this site. This field is applicable only if isSecureSiteEnabled is True.
  final pulumi.Input<List<String>?>? trustedOrigins;

  /// Creates a new [DirectLineSiteResponse].
  /// [appId] DirectLine application id
  /// [eTag] Entity Tag
  /// [isBlockUserUploadEnabled] Whether this site is enabled for block user upload.
  /// [isDetailedLoggingEnabled] Whether this site is disabled detailed logging for
  /// [isEnabled] Whether this site is enabled for DirectLine channel
  /// [isEndpointParametersEnabled] Whether this site is EndpointParameters enabled for channel
  /// [isNoStorageEnabled] Whether this no-storage site is disabled detailed logging for
  /// [isSecureSiteEnabled] Whether this site is enabled for authentication with Bot Framework.
  /// [isTokenEnabled] Whether this site is token enabled for channel
  /// [isV1Enabled] Whether this site is enabled for Bot Framework V1 protocol.
  /// [isV3Enabled] Whether this site is enabled for Bot Framework V3 protocol.
  /// [isWebChatSpeechEnabled] Whether this site is enabled for Webchat Speech
  /// [isWebchatPreviewEnabled] Whether this site is enabled for preview versions of Webchat
  /// [key] Primary key. Value only returned through POST to the action Channel List API, otherwise empty.
  /// [key2] Secondary key. Value only returned through POST to the action Channel List API, otherwise empty.
  /// [siteId] Site Id
  /// [siteName] Site name
  /// [tenantId] Tenant Id
  /// [trustedOrigins] List of Trusted Origin URLs for this site. This field is applicable only if isSecureSiteEnabled is True.
  new({
    this.appId,
    this.eTag,
    this.isBlockUserUploadEnabled,
    this.isDetailedLoggingEnabled,
    required this.isEnabled,
    this.isEndpointParametersEnabled,
    this.isNoStorageEnabled,
    this.isSecureSiteEnabled,
    required this.isTokenEnabled,
    this.isV1Enabled,
    this.isV3Enabled,
    pulumi.Input<bool?>? isWebChatSpeechEnabled,
    pulumi.Input<bool?>? isWebchatPreviewEnabled,
    required this.key,
    required this.key2,
    required this.siteId,
    required this.siteName,
    this.tenantId,
    this.trustedOrigins,
  }) : isWebChatSpeechEnabled =
           isWebChatSpeechEnabled ?? pulumi.Input.fromValue(false),
       isWebchatPreviewEnabled =
           isWebchatPreviewEnabled ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': ?appId,
      'eTag': ?eTag,
      'isBlockUserUploadEnabled': ?isBlockUserUploadEnabled,
      'isDetailedLoggingEnabled': ?isDetailedLoggingEnabled,
      'isEnabled': isEnabled,
      'isEndpointParametersEnabled': ?isEndpointParametersEnabled,
      'isNoStorageEnabled': ?isNoStorageEnabled,
      'isSecureSiteEnabled': ?isSecureSiteEnabled,
      'isTokenEnabled': isTokenEnabled,
      'isV1Enabled': ?isV1Enabled,
      'isV3Enabled': ?isV3Enabled,
      'isWebChatSpeechEnabled': ?isWebChatSpeechEnabled,
      'isWebchatPreviewEnabled': ?isWebchatPreviewEnabled,
      'key': key,
      'key2': key2,
      'siteId': siteId,
      'siteName': siteName,
      'tenantId': ?tenantId,
      'trustedOrigins': ?trustedOrigins,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeOptionalInput(map['appId'], pulumi.decodeString),
      eTag: pulumi.decodeOptionalInput(map['eTag'], pulumi.decodeString),
      isBlockUserUploadEnabled: pulumi.decodeOptionalInput(
        map['isBlockUserUploadEnabled'],
        pulumi.decodeBool,
      ),
      isDetailedLoggingEnabled: pulumi.decodeOptionalInput(
        map['isDetailedLoggingEnabled'],
        pulumi.decodeBool,
      ),
      isEnabled: pulumi.decodeInput(map['isEnabled'], pulumi.decodeBool),
      isEndpointParametersEnabled: pulumi.decodeOptionalInput(
        map['isEndpointParametersEnabled'],
        pulumi.decodeBool,
      ),
      isNoStorageEnabled: pulumi.decodeOptionalInput(
        map['isNoStorageEnabled'],
        pulumi.decodeBool,
      ),
      isSecureSiteEnabled: pulumi.decodeOptionalInput(
        map['isSecureSiteEnabled'],
        pulumi.decodeBool,
      ),
      isTokenEnabled: pulumi.decodeInput(
        map['isTokenEnabled'],
        pulumi.decodeBool,
      ),
      isV1Enabled: pulumi.decodeOptionalInput(
        map['isV1Enabled'],
        pulumi.decodeBool,
      ),
      isV3Enabled: pulumi.decodeOptionalInput(
        map['isV3Enabled'],
        pulumi.decodeBool,
      ),
      isWebChatSpeechEnabled: pulumi.decodeOptionalInput(
        map['isWebChatSpeechEnabled'],
        pulumi.decodeBool,
      ),
      isWebchatPreviewEnabled: pulumi.decodeOptionalInput(
        map['isWebchatPreviewEnabled'],
        pulumi.decodeBool,
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      key2: pulumi.decodeInput(map['key2'], pulumi.decodeString),
      siteId: pulumi.decodeInput(map['siteId'], pulumi.decodeString),
      siteName: pulumi.decodeInput(map['siteName'], pulumi.decodeString),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      trustedOrigins: pulumi.decodeOptionalInput(
        map['trustedOrigins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
