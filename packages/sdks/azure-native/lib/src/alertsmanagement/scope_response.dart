// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Target scope for a given action rule. By default scope will be the subscription. User can also provide list of resource groups or list of resources from the scope subscription as well.
class const ScopeResponse({
  /// type of target scope
  final pulumi.Input<String?>? scopeType,

  /// list of ARM IDs of the given scope type which will be the target of the given action rule.
  final pulumi.Input<List<String>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scopeType': ?scopeType, 'values': ?values};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scopeType: pulumi.decodeOptionalInput(
        map['scopeType'],
        pulumi.decodeString,
      ),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
