// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of HibernationOptions
class const HibernationOptionsResponse({
  /// &lt;p&gt;If &lt;code&gt;true&lt;/code&gt;, your instance is enabled for hibernation; otherwise, it is not enabled for hibernation.&lt;/p&gt;
  final pulumi.Input<bool?>? configured,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'configured': ?configured};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configured: pulumi.decodeOptionalInput(
        map['configured'],
        pulumi.decodeBool,
      ),
    );
  }
}
