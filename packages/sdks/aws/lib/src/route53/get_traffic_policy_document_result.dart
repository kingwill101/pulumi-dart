// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_traffic_policy_document_endpoint.dart';
import 'get_traffic_policy_document_rule.dart';

/// Result data returned by getTrafficPolicyDocument.
class const GetTrafficPolicyDocumentResult({
  final List<GetTrafficPolicyDocumentEndpoint>? endpoints,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Standard JSON policy document rendered based on the arguments above.
  final String? json,
  final String? recordType,
  final List<GetTrafficPolicyDocumentRule>? rules,
  final String? startEndpoint,
  final String? startRule,
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoints': ?switch (endpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTrafficPolicyDocumentEndpoint,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'json': ?json,
      'recordType': ?recordType,
      'rules': ?switch (rules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTrafficPolicyDocumentRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'startEndpoint': ?startEndpoint,
      'startRule': ?startRule,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoints: pulumi.decodeOptional(
        map['endpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTrafficPolicyDocumentEndpoint.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      json: pulumi.decodeOptional(map['json'], pulumi.decodeString),
      recordType: pulumi.decodeOptional(map['recordType'], pulumi.decodeString),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTrafficPolicyDocumentRule.fromMap,
        ),
      ),
      startEndpoint: pulumi.decodeOptional(
        map['startEndpoint'],
        pulumi.decodeString,
      ),
      startRule: pulumi.decodeOptional(map['startRule'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
