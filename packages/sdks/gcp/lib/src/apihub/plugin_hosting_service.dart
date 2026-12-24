// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PluginHostingService({
  /// The URI of the service implemented by the plugin developer, used to
  /// invoke the plugin's functionality. This information is only required for
  /// user defined plugins.
  final pulumi.Input<String?>? serviceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serviceUri': ?serviceUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceUri: pulumi.decodeOptionalInput(
        map['serviceUri'],
        pulumi.decodeString,
      ),
    );
  }
}
