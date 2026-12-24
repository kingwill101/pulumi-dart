// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_app_engine_http_target_app_engine_routing.dart';

class const JobAppEngineHttpTarget({
  /// App Engine Routing setting for the job.
  /// Structure is documented below.
  final pulumi.Input<JobAppEngineHttpTargetAppEngineRouting?>? appEngineRouting,

  /// HTTP request body.
  /// A request body is allowed only if the HTTP method is POST or PUT.
  /// It will result in invalid argument error to set a body on a job with an incompatible HttpMethod.
  /// A base64-encoded string.
  final pulumi.Input<String?>? body,

  /// HTTP request headers.
  /// This map contains the header field names and values.
  /// Headers can be set when the job is created.
  final pulumi.Input<Map<String, String>?>? headers,

  /// Which HTTP method to use for the request.
  final pulumi.Input<String?>? httpMethod,

  /// The relative URI.
  /// The relative URL must begin with "/" and must be a valid HTTP relative URL.
  /// It can contain a path, query string arguments, and \# fragments.
  /// If the relative URL is empty, then the root path "/" will be used.
  /// No spaces are allowed, and the maximum length allowed is 2083 characters
  required final pulumi.Input<String> relativeUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appEngineRouting':
          ?pulumi.Input.mapOptionalInputValue<
            JobAppEngineHttpTargetAppEngineRouting,
            Map<String, dynamic>
          >(appEngineRouting, (value) => value.toMap()),
      'body': ?body,
      'headers': ?headers,
      'httpMethod': ?httpMethod,
      'relativeUri': relativeUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appEngineRouting: pulumi.decodeOptionalObjectInput(
        map['appEngineRouting'],
        JobAppEngineHttpTargetAppEngineRouting.fromMap,
      ),
      body: pulumi.decodeOptionalInput(map['body'], pulumi.decodeString),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      httpMethod: pulumi.decodeOptionalInput(
        map['httpMethod'],
        pulumi.decodeString,
      ),
      relativeUri: pulumi.decodeInput(map['relativeUri'], pulumi.decodeString),
    );
  }
}
