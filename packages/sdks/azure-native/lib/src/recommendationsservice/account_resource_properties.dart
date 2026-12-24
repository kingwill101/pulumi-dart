// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cors_rule.dart';
import 'endpoint_authentication.dart';

/// Account resource properties.
class const AccountResourceProperties({
  /// Account configuration. This can only be set at RecommendationsService Account creation.
  final pulumi.Input<dynamic>? configuration,

  /// The list of CORS details.
  final pulumi.Input<List<CorsRule>?>? cors,

  /// The list of service endpoints authentication details.
  final pulumi.Input<List<EndpointAuthentication>?>? endpointAuthentications,

  /// Connection string to write Accounts reports to.
  final pulumi.Input<String?>? reportsConnectionString,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration': ?configuration,
      'cors':
          ?pulumi.Input.mapOptionalInputValue<
            List<CorsRule>,
            List<Map<String, dynamic>>
          >(
            cors,
            (value) => pulumi.Input.encodeList<CorsRule, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'endpointAuthentications':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointAuthentication>,
            List<Map<String, dynamic>>
          >(
            endpointAuthentications,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointAuthentication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'reportsConnectionString': ?reportsConnectionString,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeOptionalInput(
        map['configuration'],
        (value) => value,
      ),
      cors: pulumi.decodeOptionalInput(
        map['cors'],
        (value) => pulumi.decodeObjectList(value, CorsRule.fromMap),
      ),
      endpointAuthentications: pulumi.decodeOptionalInput(
        map['endpointAuthentications'],
        (value) =>
            pulumi.decodeObjectList(value, EndpointAuthentication.fromMap),
      ),
      reportsConnectionString: pulumi.decodeOptionalInput(
        map['reportsConnectionString'],
        pulumi.decodeString,
      ),
    );
  }
}
