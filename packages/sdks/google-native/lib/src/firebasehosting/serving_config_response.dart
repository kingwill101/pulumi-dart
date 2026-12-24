// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'header_response.dart';
import 'i18n_config_response.dart';
import 'redirect_response.dart';
import 'rewrite_response.dart';

/// The configuration for how incoming requests to a site should be routed and processed before serving content. The URL request paths are matched against the specified URL patterns in the configuration, then Hosting applies the applicable configuration according to a specific [priority order](https://firebase.google.com/docs/hosting/full-config#hosting_priority_order).
class const ServingConfigResponse({
  /// How to handle well known App Association files.
  required final pulumi.Input<String> appAssociation,

  /// Defines whether to drop the file extension from uploaded files.
  required final pulumi.Input<bool> cleanUrls,

  /// An array of objects, where each object specifies a URL pattern that, if matched to the request URL path, triggers Hosting to apply the specified custom response headers.
  required final pulumi.Input<List<HeaderResponse>> headers,

  /// Optional. Defines i18n rewrite behavior.
  required final pulumi.Input<I18nConfigResponse> i18n,

  /// An array of objects (called redirect rules), where each rule specifies a URL pattern that, if matched to the request URL path, triggers Hosting to respond with a redirect to the specified destination path.
  required final pulumi.Input<List<RedirectResponse>> redirects,

  /// An array of objects (called rewrite rules), where each rule specifies a URL pattern that, if matched to the request URL path, triggers Hosting to respond as if the service were given the specified destination URL.
  required final pulumi.Input<List<RewriteResponse>> rewrites,

  /// Defines how to handle a trailing slash in the URL path.
  required final pulumi.Input<String> trailingSlashBehavior,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appAssociation': appAssociation,
      'cleanUrls': cleanUrls,
      'headers':
          pulumi.Input.mapInputValue<
            List<HeaderResponse>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<HeaderResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'i18n':
          pulumi.Input.mapInputValue<I18nConfigResponse, Map<String, dynamic>>(
            i18n,
            (value) => value.toMap(),
          ),
      'redirects':
          pulumi.Input.mapInputValue<
            List<RedirectResponse>,
            List<Map<String, dynamic>>
          >(
            redirects,
            (value) =>
                pulumi.Input.encodeList<RedirectResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'rewrites':
          pulumi.Input.mapInputValue<
            List<RewriteResponse>,
            List<Map<String, dynamic>>
          >(
            rewrites,
            (value) =>
                pulumi.Input.encodeList<RewriteResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'trailingSlashBehavior': trailingSlashBehavior,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appAssociation: pulumi.decodeInput(
        map['appAssociation'],
        pulumi.decodeString,
      ),
      cleanUrls: pulumi.decodeInput(map['cleanUrls'], pulumi.decodeBool),
      headers: pulumi.decodeInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(value, HeaderResponse.fromMap),
      ),
      i18n: pulumi.decodeObjectInput(map['i18n'], I18nConfigResponse.fromMap),
      redirects: pulumi.decodeInput(
        map['redirects'],
        (value) => pulumi.decodeObjectList(value, RedirectResponse.fromMap),
      ),
      rewrites: pulumi.decodeInput(
        map['rewrites'],
        (value) => pulumi.decodeObjectList(value, RewriteResponse.fromMap),
      ),
      trailingSlashBehavior: pulumi.decodeInput(
        map['trailingSlashBehavior'],
        pulumi.decodeString,
      ),
    );
  }
}
