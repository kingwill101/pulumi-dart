// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// FQDN Outbound Rule for the managed network of a machine learning workspace.
class const FqdnOutboundRuleResponse({
  /// Category of a managed network Outbound Rule of a machine learning workspace.
  final pulumi.Input<String?>? category,
  final pulumi.Input<String?>? destination,

  /// Error information about an outbound rule of a machine learning workspace if RuleStatus is failed.
  required final pulumi.Input<String> errorInformation,
  required final pulumi.Input<List<String>> parentRuleNames,

  /// Type of a managed network Outbound Rule of a machine learning workspace.
  final pulumi.Input<String?>? status,

  /// Type of a managed network Outbound Rule of a machine learning workspace.
  /// Expected value is 'FQDN'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': ?category,
      'destination': ?destination,
      'errorInformation': errorInformation,
      'parentRuleNames': parentRuleNames,
      'status': ?status,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeOptionalInput(
        map['category'],
        pulumi.decodeString,
      ),
      destination: pulumi.decodeOptionalInput(
        map['destination'],
        pulumi.decodeString,
      ),
      errorInformation: pulumi.decodeInput(
        map['errorInformation'],
        pulumi.decodeString,
      ),
      parentRuleNames: pulumi.decodeInput(
        map['parentRuleNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
