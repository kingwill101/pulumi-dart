// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency.dart';
import 'activity_policy.dart';
import 'dataset_reference.dart';
import 'integration_runtime_reference.dart';
import 'linked_service_reference.dart';
import 'user_property.dart';
import 'web_activity_authentication.dart';

/// Web activity.
class const WebActivity({
  /// Authentication method used for calling the endpoint.
  final pulumi.Input<WebActivityAuthentication?>? authentication,

  /// Represents the payload that will be sent to the endpoint. Required for POST/PUT method, not allowed for GET method Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? body,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? connectVia,

  /// List of datasets passed to web endpoint.
  final pulumi.Input<List<DatasetReference>?>? datasets,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependency>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// When set to true, Certificate validation will be disabled.
  final pulumi.Input<bool?>? disableCertValidation,

  /// Represents the headers that will be sent to the request. For example, to set the language and type on a request: "headers" : { "Accept-Language": "en-us", "Content-Type": "application/json" }. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? headers,

  /// Timeout for the HTTP request to get a response. Format is in TimeSpan (hh:mm:ss). This value is the timeout to get a response, not the activity timeout. The default value is 00:01:00 (1 minute). The range is from 1 to 10 minutes
  final pulumi.Input<dynamic>? httpRequestTimeout,

  /// Linked service reference.
  final pulumi.Input<LinkedServiceReference?>? linkedServiceName,

  /// List of linked services passed to web endpoint.
  final pulumi.Input<List<LinkedServiceReference>?>? linkedServices,

  /// Rest API method for target endpoint.
  required final pulumi.Input<dynamic> method,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<dynamic>? onInactiveMarkAs,

  /// Activity policy.
  final pulumi.Input<ActivityPolicy?>? policy,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<dynamic>? state,

  /// Option to disable invoking HTTP GET on location given in response header of a HTTP 202 Response. If set true, it stops invoking HTTP GET on http location given in response header. If set false then continues to invoke HTTP GET call on location given in http response headers.
  final pulumi.Input<bool?>? turnOffAsync,

  /// Type of activity.
  /// Expected value is 'WebActivity'.
  required final pulumi.Input<String> type,

  /// Web activity target endpoint and path. Type: string (or Expression with resultType string).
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
      'connectVia':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReference,
            Map<String, dynamic>
          >(connectVia, (value) => value.toMap()),
      'datasets':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatasetReference>,
            List<Map<String, dynamic>>
          >(
            datasets,
            (value) =>
                pulumi.Input.encodeList<DatasetReference, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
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
      'disableCertValidation': ?disableCertValidation,
      'headers': ?headers,
      'httpRequestTimeout': ?httpRequestTimeout,
      'linkedServiceName':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReference,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'linkedServices':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinkedServiceReference>,
            List<Map<String, dynamic>>
          >(
            linkedServices,
            (value) =>
                pulumi.Input.encodeList<
                  LinkedServiceReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'method': method,
      'name': name,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            ActivityPolicy,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'state': ?state,
      'turnOffAsync': ?turnOffAsync,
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
      connectVia: pulumi.decodeOptionalObjectInput(
        map['connectVia'],
        IntegrationRuntimeReference.fromMap,
      ),
      datasets: pulumi.decodeOptionalInput(
        map['datasets'],
        (value) => pulumi.decodeObjectList(value, DatasetReference.fromMap),
      ),
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) => pulumi.decodeObjectList(value, ActivityDependency.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disableCertValidation: pulumi.decodeOptionalInput(
        map['disableCertValidation'],
        pulumi.decodeBool,
      ),
      headers: pulumi.decodeOptionalInput(map['headers'], (value) => value),
      httpRequestTimeout: pulumi.decodeOptionalInput(
        map['httpRequestTimeout'],
        (value) => value,
      ),
      linkedServiceName: pulumi.decodeOptionalObjectInput(
        map['linkedServiceName'],
        LinkedServiceReference.fromMap,
      ),
      linkedServices: pulumi.decodeOptionalInput(
        map['linkedServices'],
        (value) =>
            pulumi.decodeObjectList(value, LinkedServiceReference.fromMap),
      ),
      method: pulumi.decodeInput(map['method'], (value) => value),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        (value) => value,
      ),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        ActivityPolicy.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      turnOffAsync: pulumi.decodeOptionalInput(
        map['turnOffAsync'],
        pulumi.decodeBool,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], (value) => value),
      userProperties: pulumi.decodeOptionalInput(
        map['userProperties'],
        (value) => pulumi.decodeObjectList(value, UserProperty.fromMap),
      ),
    );
  }
}
