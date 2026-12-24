// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_function_auth_type.dart';
import 'web_function_endpoint_type.dart';
import 'web_function_revision_weight.dart';

/// {@template pulumi_lambda_web_function_endpoint_args_doc}
/// The set of arguments for WebFunctionEndpoint.
/// {@endtemplate}
/// {@macro pulumi_lambda_web_function_endpoint_args_doc}
class const WebFunctionEndpointArgs({
  /// Choose `IamAuth` to let Lambda check whether the caller has permission. Choose
  /// `ApplicationManaged` to let anyone reach your app and handle access in your own code.
  required final pulumi.Input<WebFunctionAuthType> authType,

  /// Physical endpoint name.
  ///
  /// Default - Automatically named by the AWS Native provider.
  final pulumi.Input<String?>? endpointName,

  /// HomeRegion serves only the function's home Region. MultiRegion uses a single global URL with
  /// latency-based routing. PerRegion exposes a separate URL for each serving Region. Changing the
  /// endpoint type replaces the endpoint and can change its URLs.
  ///
  /// Default - HomeRegion.
  final pulumi.Input<WebFunctionEndpointType?>? endpointType,

  /// Name of the Web Function to serve.
  required final pulumi.Input<String> functionName,

  /// Maximum concurrent execution environments for the endpoint, from 2 through 10,000.
  ///
  /// Default - No endpoint-specific cap; your account's vCPU quota applies.
  final pulumi.Input<double?>? maxEnvironments,

  /// For `MultiRegion` or `PerRegion`, list at least one AWS Region besides the function's home
  /// Region. Lambda includes the home Region automatically.
  ///
  /// Adding or removing a serving Region requires a new endpoint with new URLs. The Web Function and
  /// its revisions stay in place. To keep serving traffic during the move, create a second endpoint
  /// and switch clients to it before removing the first one.
  ///
  /// Default - No additional Regions.
  final pulumi.Input<List<String>?>? regions,

  /// Maximum requests per second for the endpoint. Use zero to reject all new requests. Otherwise
  /// use 100 through 1,000 in steps of 100 or 2,000 through 10,000 in steps of 1,000, subject to
  /// availability in your serving Regions.
  ///
  /// Default - No endpoint-specific cap; your account's rate limit quota applies.
  final pulumi.Input<double?>? requestsPerSecond,

  /// Choose which revisions receive traffic.
  ///
  /// To send all traffic to the app's current revision:
  ///
  /// ```ts
  /// [{ revisionId: app.revisionId }];
  /// ```
  ///
  /// To send 10% of traffic to a candidate revision:
  ///
  /// ```ts
  /// [
  ///   { revisionId: stableId, weight: 90 },
  ///   { revisionId: candidateId, weight: 10 },
  /// ];
  /// ```
  ///
  /// When splitting traffic, use positive whole-number percentages that add up to 100.
  required final pulumi.Input<List<WebFunctionRevisionWeight>> revisions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authType': pulumi.Input.mapInputValue<WebFunctionAuthType, String>(
        authType,
        (value) => value.wireValue,
      ),
      'endpointName': ?endpointName,
      'endpointType':
          ?pulumi.Input.mapOptionalInputValue<WebFunctionEndpointType, String>(
            endpointType,
            (value) => value.wireValue,
          ),
      'functionName': functionName,
      'maxEnvironments': ?maxEnvironments,
      'regions': ?regions,
      'requestsPerSecond': ?requestsPerSecond,
      'revisions':
          pulumi.Input.mapInputValue<
            List<WebFunctionRevisionWeight>,
            List<Map<String, dynamic>>
          >(
            revisions,
            (value) =>
                pulumi.Input.encodeList<
                  WebFunctionRevisionWeight,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authType: pulumi.decodeEnumInput(
        map['authType'],
        WebFunctionAuthType.fromValue,
      ),
      endpointName: pulumi.decodeOptionalInput(
        map['endpointName'],
        pulumi.decodeString,
      ),
      endpointType: pulumi.decodeEnumOptionalInput(
        map['endpointType'],
        WebFunctionEndpointType.fromValue,
      ),
      functionName: pulumi.decodeInput(
        map['functionName'],
        pulumi.decodeString,
      ),
      maxEnvironments: pulumi.decodeOptionalInput(
        map['maxEnvironments'],
        pulumi.decodeNumber,
      ),
      regions: pulumi.decodeOptionalInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      requestsPerSecond: pulumi.decodeOptionalInput(
        map['requestsPerSecond'],
        pulumi.decodeNumber,
      ),
      revisions: pulumi.decodeInput(
        map['revisions'],
        (value) =>
            pulumi.decodeObjectList(value, WebFunctionRevisionWeight.fromMap),
      ),
    );
  }
}
