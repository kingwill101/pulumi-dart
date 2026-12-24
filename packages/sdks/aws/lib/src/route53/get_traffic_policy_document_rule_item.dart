// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTrafficPolicyDocumentRuleItem({
  final pulumi.Input<String?>? endpointReference,
  final pulumi.Input<String?>? healthCheck,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointReference': ?endpointReference,
      'healthCheck': ?healthCheck,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointReference: pulumi.decodeOptionalInput(
        map['endpointReference'],
        pulumi.decodeString,
      ),
      healthCheck: pulumi.decodeOptionalInput(
        map['healthCheck'],
        pulumi.decodeString,
      ),
    );
  }
}
