// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of ProcessorFeature
class const ProcessorFeatureResponse({
  /// &lt;p&gt;The name of the processor feature. Valid names are &lt;code&gt;coreCount&lt;/code&gt; and &lt;code&gt;threadsPerCore&lt;/code&gt;.&lt;/p&gt;
  final pulumi.Input<String?>? name,

  /// &lt;p&gt;The value of a processor feature name.&lt;/p&gt;
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
