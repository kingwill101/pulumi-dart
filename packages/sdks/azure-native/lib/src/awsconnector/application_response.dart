// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Application
class const ApplicationResponse({
  /// &lt;p&gt;This option is for advanced users only. This is meta information about third-party applications that third-party vendors use for testing purposes.&lt;/p&gt;
  final pulumi.Input<Map<String, String>?>? additionalInfo,

  /// &lt;p&gt;Arguments for Amazon EMR to pass to the application.&lt;/p&gt;
  final pulumi.Input<List<String>?>? args,

  /// &lt;p&gt;The name of the application.&lt;/p&gt;
  final pulumi.Input<String?>? name,

  /// &lt;p&gt;The version of the application.&lt;/p&gt;
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalInfo': ?additionalInfo,
      'args': ?args,
      'name': ?name,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalInfo: pulumi.decodeOptionalInput(
        map['additionalInfo'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      args: pulumi.decodeOptionalInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
