// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_domain_response.dart';
import 'http_route_provisioning_errors_response.dart';
import 'http_route_rule_response.dart';

/// Http Route Config properties
class const HttpRouteConfigResponseProperties({
  /// Custom domain bindings for http Routes' hostnames.
  final pulumi.Input<List<CustomDomainResponse>?>? customDomains,

  /// FQDN of the route resource.
  required final pulumi.Input<String> fqdn,

  /// List of errors when trying to reconcile http routes
  required final pulumi.Input<List<HttpRouteProvisioningErrorsResponse>>
  provisioningErrors,

  /// The provisioning state of the Http Route Config in cluster
  required final pulumi.Input<String> provisioningState,

  /// Routing Rules for http route resource.
  final pulumi.Input<List<HttpRouteRuleResponse>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customDomains':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomDomainResponse>,
            List<Map<String, dynamic>>
          >(
            customDomains,
            (value) =>
                pulumi.Input.encodeList<
                  CustomDomainResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fqdn': fqdn,
      'provisioningErrors':
          pulumi.Input.mapInputValue<
            List<HttpRouteProvisioningErrorsResponse>,
            List<Map<String, dynamic>>
          >(
            provisioningErrors,
            (value) =>
                pulumi.Input.encodeList<
                  HttpRouteProvisioningErrorsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<HttpRouteRuleResponse>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  HttpRouteRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customDomains: pulumi.decodeOptionalInput(
        map['customDomains'],
        (value) => pulumi.decodeObjectList(value, CustomDomainResponse.fromMap),
      ),
      fqdn: pulumi.decodeInput(map['fqdn'], pulumi.decodeString),
      provisioningErrors: pulumi.decodeInput(
        map['provisioningErrors'],
        (value) => pulumi.decodeObjectList(
          value,
          HttpRouteProvisioningErrorsResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, HttpRouteRuleResponse.fromMap),
      ),
    );
  }
}
