// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2modelsIntentKendraConfiguration({
  /// ARN of the Kendra index.
  required final pulumi.Input<String> kendraIndex,

  /// Query filter string for Kendra.
  final pulumi.Input<String?>? queryFilterString,

  /// Whether the query filter string is enabled.
  final pulumi.Input<bool?>? queryFilterStringEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kendraIndex': kendraIndex,
      'queryFilterString': ?queryFilterString,
      'queryFilterStringEnabled': ?queryFilterStringEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kendraIndex: pulumi.decodeInput(map['kendraIndex'], pulumi.decodeString),
      queryFilterString: pulumi.decodeOptionalInput(
        map['queryFilterString'],
        pulumi.decodeString,
      ),
      queryFilterStringEnabled: pulumi.decodeOptionalInput(
        map['queryFilterStringEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
