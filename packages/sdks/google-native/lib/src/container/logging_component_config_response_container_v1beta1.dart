// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// LoggingComponentConfig is cluster logging component configuration.
class const LoggingComponentConfigResponseContainerV1beta1({
  /// Select components to collect logs. An empty set would disable all logging.
  required final pulumi.Input<List<String>> enableComponents,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableComponents': enableComponents};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableComponents: pulumi.decodeInput(
        map['enableComponents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
