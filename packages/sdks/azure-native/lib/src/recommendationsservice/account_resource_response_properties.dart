// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cors_rule_response.dart';
import 'endpoint_authentication_response.dart';

/// Account resource properties.
class const AccountResourceResponseProperties({
  /// Account configuration. This can only be set at RecommendationsService Account creation.
  final pulumi.Input<String?>? configuration,

  /// The list of CORS details.
  final pulumi.Input<List<CorsRuleResponse>?>? cors,

  /// The list of service endpoints authentication details.
  final pulumi.Input<List<EndpointAuthenticationResponse>?>?
  endpointAuthentications,

  /// The resource provisioning state.
  required final pulumi.Input<String> provisioningState,

  /// Connection string to write Accounts reports to.
  final pulumi.Input<String?>? reportsConnectionString,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration': ?configuration,
      'cors':
          ?pulumi.Input.mapOptionalInputValue<
            List<CorsRuleResponse>,
            List<Map<String, dynamic>>
          >(
            cors,
            (value) =>
                pulumi.Input.encodeList<CorsRuleResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'endpointAuthentications':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointAuthenticationResponse>,
            List<Map<String, dynamic>>
          >(
            endpointAuthentications,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointAuthenticationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'reportsConnectionString': ?reportsConnectionString,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeOptionalInput(
        map['configuration'],
        pulumi.decodeString,
      ),
      cors: pulumi.decodeOptionalInput(
        map['cors'],
        (value) => pulumi.decodeObjectList(value, CorsRuleResponse.fromMap),
      ),
      endpointAuthentications: pulumi.decodeOptionalInput(
        map['endpointAuthentications'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointAuthenticationResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      reportsConnectionString: pulumi.decodeOptionalInput(
        map['reportsConnectionString'],
        pulumi.decodeString,
      ),
    );
  }
}
