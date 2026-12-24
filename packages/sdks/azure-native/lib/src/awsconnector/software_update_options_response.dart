// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of SoftwareUpdateOptions
class const SoftwareUpdateOptionsResponse({
  /// &lt;p&gt;Whether automatic service software updates are enabled for the domain.&lt;/p&gt;
  final pulumi.Input<bool?>? autoSoftwareUpdateEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoSoftwareUpdateEnabled': ?autoSoftwareUpdateEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoSoftwareUpdateEnabled: pulumi.decodeOptionalInput(
        map['autoSoftwareUpdateEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
