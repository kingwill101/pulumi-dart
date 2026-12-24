// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Parameters that define the flow log format.
class FlowLogFormatParametersResponse {
  /// The file type of flow log.
  final pulumi.Input<String?>? type;

  /// The version (revision) of the flow log.
  final pulumi.Input<int?>? version;

  /// Creates a new [FlowLogFormatParametersResponse].
  /// [type] The file type of flow log.
  /// [version] The version (revision) of the flow log.
  new({this.type, pulumi.Input<int?>? version})
    : version = version ?? pulumi.Input.fromValue(0);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': ?type, 'version': ?version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
    );
  }
}
