// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_rule_set_object_filter_source_object_identifier.dart';

class const StreamRuleSetObjectFilter({
  /// Specific source object identifier.
  /// Structure is documented below.
  final pulumi.Input<StreamRuleSetObjectFilterSourceObjectIdentifier?>?
  sourceObjectIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceObjectIdentifier':
          ?pulumi.Input.mapOptionalInputValue<
            StreamRuleSetObjectFilterSourceObjectIdentifier,
            Map<String, dynamic>
          >(sourceObjectIdentifier, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceObjectIdentifier: pulumi.decodeOptionalObjectInput(
        map['sourceObjectIdentifier'],
        StreamRuleSetObjectFilterSourceObjectIdentifier.fromMap,
      ),
    );
  }
}
