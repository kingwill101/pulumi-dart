// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_applications_result_scim_config_mapping_operations.dart';

class const GetZeroTrustAccessApplicationsResultScimConfigMapping({
  /// Whether or not this mapping is enabled.
  required final pulumi.Input<bool> enabled,

  /// A [SCIM filter expression](https://datatracker.ietf.org/doc/html/rfc7644#section-3.4.2.2) that matches resources that should be provisioned to this application.
  required final pulumi.Input<String> filter,

  /// Whether or not this mapping applies to creates, updates, or deletes.
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultScimConfigMappingOperations
  >
  operations,

  /// Which SCIM resource type this mapping applies to.
  required final pulumi.Input<String> schema,

  /// The level of adherence to outbound resource schemas when provisioning to this mapping. ‘Strict’ removes unknown values, while ‘passthrough’ passes unknown values to the target.
  /// Available values: "strict", "passthrough".
  required final pulumi.Input<String> strictness,

  /// A [JSONata](https://jsonata.org/) expression that transforms the resource before provisioning it in the application.
  required final pulumi.Input<String> transformJsonata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'filter': filter,
      'operations':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultScimConfigMappingOperations,
            Map<String, dynamic>
          >(operations, (value) => value.toMap()),
      'schema': schema,
      'strictness': strictness,
      'transformJsonata': transformJsonata,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      filter: pulumi.decodeInput(map['filter'], pulumi.decodeString),
      operations: pulumi.decodeObjectInput(
        map['operations'],
        GetZeroTrustAccessApplicationsResultScimConfigMappingOperations.fromMap,
      ),
      schema: pulumi.decodeInput(map['schema'], pulumi.decodeString),
      strictness: pulumi.decodeInput(map['strictness'], pulumi.decodeString),
      transformJsonata: pulumi.decodeInput(
        map['transformJsonata'],
        pulumi.decodeString,
      ),
    );
  }
}
