// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';

/// Redirect configuration of an application gateway.
class const ApplicationGatewayRedirectConfigurationResponse({
  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Include path in the redirected url.
  final pulumi.Input<bool?>? includePath,

  /// Include query string in the redirected url.
  final pulumi.Input<bool?>? includeQueryString,

  /// Name of the redirect configuration that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// Path rules specifying redirect configuration.
  final pulumi.Input<List<SubResourceResponse>?>? pathRules,

  /// HTTP redirection type.
  final pulumi.Input<String?>? redirectType,

  /// Request routing specifying redirect configuration.
  final pulumi.Input<List<SubResourceResponse>?>? requestRoutingRules,

  /// Reference to a listener to redirect the request to.
  final pulumi.Input<SubResourceResponse?>? targetListener,

  /// Url to redirect the request to.
  final pulumi.Input<String?>? targetUrl,

  /// Type of the resource.
  required final pulumi.Input<String> type,

  /// Url path maps specifying default redirect configuration.
  final pulumi.Input<List<SubResourceResponse>?>? urlPathMaps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': etag,
      'id': ?id,
      'includePath': ?includePath,
      'includeQueryString': ?includeQueryString,
      'name': ?name,
      'pathRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            pathRules,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'redirectType': ?redirectType,
      'requestRoutingRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            requestRoutingRules,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetListener':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(targetListener, (value) => value.toMap()),
      'targetUrl': ?targetUrl,
      'type': type,
      'urlPathMaps':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            urlPathMaps,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      includePath: pulumi.decodeOptionalInput(
        map['includePath'],
        pulumi.decodeBool,
      ),
      includeQueryString: pulumi.decodeOptionalInput(
        map['includeQueryString'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pathRules: pulumi.decodeOptionalInput(
        map['pathRules'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      redirectType: pulumi.decodeOptionalInput(
        map['redirectType'],
        pulumi.decodeString,
      ),
      requestRoutingRules: pulumi.decodeOptionalInput(
        map['requestRoutingRules'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      targetListener: pulumi.decodeOptionalObjectInput(
        map['targetListener'],
        SubResourceResponse.fromMap,
      ),
      targetUrl: pulumi.decodeOptionalInput(
        map['targetUrl'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      urlPathMaps: pulumi.decodeOptionalInput(
        map['urlPathMaps'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
    );
  }
}
