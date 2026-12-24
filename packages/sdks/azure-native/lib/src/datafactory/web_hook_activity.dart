// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency.dart';
import 'secure_input_output_policy.dart';
import 'user_property.dart';
import 'web_activity_authentication.dart';

/// WebHook activity.
class const WebHookActivity({
  /// Authentication method used for calling the endpoint.
  final pulumi.Input<WebActivityAuthentication?>? authentication,

  /// Represents the payload that will be sent to the endpoint. Required for POST/PUT method, not allowed for GET method Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? body,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependency>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// Represents the headers that will be sent to the request. For example, to set the language and type on a request: "headers" : { "Accept-Language": "en-us", "Content-Type": "application/json" }. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? headers,

  /// Rest API method for target endpoint.
  required final pulumi.Input<dynamic> method,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<dynamic>? onInactiveMarkAs,

  /// Activity policy.
  final pulumi.Input<SecureInputOutputPolicy?>? policy,

  /// When set to true, statusCode, output and error in callback request body will be consumed by activity. The activity can be marked as failed by setting statusCode &gt;= 400 in callback request. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? reportStatusOnCallBack,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<dynamic>? state,

  /// The timeout within which the webhook should be called back. If there is no value specified, it defaults to 10 minutes. Type: string. Pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<String?>? timeout,

  /// Type of activity.
  /// Expected value is 'WebHook'.
  required final pulumi.Input<String> type,

  /// WebHook activity target endpoint and path. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> url,

  /// Activity user properties.
  final pulumi.Input<List<UserProperty>?>? userProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            WebActivityAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'body': ?body,
      'dependsOn':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActivityDependency>,
            List<Map<String, dynamic>>
          >(
            dependsOn,
            (value) =>
                pulumi.Input.encodeList<
                  ActivityDependency,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'headers': ?headers,
      'method': method,
      'name': name,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            SecureInputOutputPolicy,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'reportStatusOnCallBack': ?reportStatusOnCallBack,
      'state': ?state,
      'timeout': ?timeout,
      'type': type,
      'url': url,
      'userProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserProperty>,
            List<Map<String, dynamic>>
          >(
            userProperties,
            (value) =>
                pulumi.Input.encodeList<UserProperty, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        WebActivityAuthentication.fromMap,
      ),
      body: pulumi.decodeOptionalInput(map['body'], (value) => value),
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) => pulumi.decodeObjectList(value, ActivityDependency.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      headers: pulumi.decodeOptionalInput(map['headers'], (value) => value),
      method: pulumi.decodeInput(map['method'], (value) => value),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        (value) => value,
      ),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        SecureInputOutputPolicy.fromMap,
      ),
      reportStatusOnCallBack: pulumi.decodeOptionalInput(
        map['reportStatusOnCallBack'],
        (value) => value,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], (value) => value),
      userProperties: pulumi.decodeOptionalInput(
        map['userProperties'],
        (value) => pulumi.decodeObjectList(value, UserProperty.fromMap),
      ),
    );
  }
}
