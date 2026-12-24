// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';

/// Redirect configuration of an application gateway.
class const ApplicationGatewayRedirectConfiguration({
  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Include path in the redirected url.
  final pulumi.Input<bool?>? includePath,

  /// Include query string in the redirected url.
  final pulumi.Input<bool?>? includeQueryString,

  /// Name of the redirect configuration that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// Path rules specifying redirect configuration.
  final pulumi.Input<List<SubResource>?>? pathRules,

  /// HTTP redirection type.
  final pulumi.Input<dynamic>? redirectType,

  /// Request routing specifying redirect configuration.
  final pulumi.Input<List<SubResource>?>? requestRoutingRules,

  /// Reference to a listener to redirect the request to.
  final pulumi.Input<SubResource?>? targetListener,

  /// Url to redirect the request to.
  final pulumi.Input<String?>? targetUrl,

  /// Url path maps specifying default redirect configuration.
  final pulumi.Input<List<SubResource>?>? urlPathMaps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'includePath': ?includePath,
      'includeQueryString': ?includeQueryString,
      'name': ?name,
      'pathRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResource>,
            List<Map<String, dynamic>>
          >(
            pathRules,
            (value) =>
                pulumi.Input.encodeList<SubResource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'redirectType': ?redirectType,
      'requestRoutingRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResource>,
            List<Map<String, dynamic>>
          >(
            requestRoutingRules,
            (value) =>
                pulumi.Input.encodeList<SubResource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'targetListener':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(targetListener, (value) => value.toMap()),
      'targetUrl': ?targetUrl,
      'urlPathMaps':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResource>,
            List<Map<String, dynamic>>
          >(
            urlPathMaps,
            (value) =>
                pulumi.Input.encodeList<SubResource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
        (value) => pulumi.decodeObjectList(value, SubResource.fromMap),
      ),
      redirectType: pulumi.decodeOptionalInput(
        map['redirectType'],
        (value) => value,
      ),
      requestRoutingRules: pulumi.decodeOptionalInput(
        map['requestRoutingRules'],
        (value) => pulumi.decodeObjectList(value, SubResource.fromMap),
      ),
      targetListener: pulumi.decodeOptionalObjectInput(
        map['targetListener'],
        SubResource.fromMap,
      ),
      targetUrl: pulumi.decodeOptionalInput(
        map['targetUrl'],
        pulumi.decodeString,
      ),
      urlPathMaps: pulumi.decodeOptionalInput(
        map['urlPathMaps'],
        (value) => pulumi.decodeObjectList(value, SubResource.fromMap),
      ),
    );
  }
}
