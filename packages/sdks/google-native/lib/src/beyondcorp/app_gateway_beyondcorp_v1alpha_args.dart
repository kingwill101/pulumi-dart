// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_gateway_host_type_beyondcorp_v1alpha.dart';
import 'app_gateway_type_beyondcorp_v1alpha.dart';

/// {@template pulumi_beyondcorp_v1alpha_app_gateway_beyondcorp_v1alpha_args_doc}
/// The set of arguments for AppGateway.
/// {@endtemplate}
/// {@macro pulumi_beyondcorp_v1alpha_app_gateway_beyondcorp_v1alpha_args_doc}
class const AppGatewayBeyondcorpV1alphaArgs({
  /// Optional. User-settable AppGateway resource ID. * Must start with a letter. * Must contain between 4-63 characters from `/a-z-/`. * Must end with a number or a letter.
  final pulumi.Input<String?>? appGatewayId,

  /// Optional. An arbitrary user-provided name for the AppGateway. Cannot exceed 64 characters.
  final pulumi.Input<String?>? displayName,

  /// The type of hosting used by the AppGateway.
  required final pulumi.Input<AppGatewayHostTypeBeyondcorpV1alpha> hostType,

  /// Optional. Resource labels to represent user provided metadata.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Unique resource name of the AppGateway. The name is ignored when creating an AppGateway.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Optional. An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server will guarantee that for at least 60 minutes since the first request. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// The type of network connectivity used by the AppGateway.
  required final pulumi.Input<AppGatewayTypeBeyondcorpV1alpha> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appGatewayId': ?appGatewayId,
      'displayName': ?displayName,
      'hostType':
          pulumi.Input.mapInputValue<
            AppGatewayHostTypeBeyondcorpV1alpha,
            String
          >(hostType, (value) => value.wireValue),
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'requestId': ?requestId,
      'type':
          pulumi.Input.mapInputValue<AppGatewayTypeBeyondcorpV1alpha, String>(
            type,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appGatewayId: pulumi.decodeOptionalInput(
        map['appGatewayId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      hostType: pulumi.decodeEnumInput(
        map['hostType'],
        AppGatewayHostTypeBeyondcorpV1alpha.fromValue,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeEnumInput(
        map['type'],
        AppGatewayTypeBeyondcorpV1alpha.fromValue,
      ),
    );
  }
}
