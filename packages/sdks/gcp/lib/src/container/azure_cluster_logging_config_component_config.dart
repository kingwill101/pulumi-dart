// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AzureClusterLoggingConfigComponentConfig({
  /// Components of the logging configuration to be enabled.
  final pulumi.Input<List<String>?>? enableComponents,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableComponents': ?enableComponents};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableComponents: pulumi.decodeOptionalInput(
        map['enableComponents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
