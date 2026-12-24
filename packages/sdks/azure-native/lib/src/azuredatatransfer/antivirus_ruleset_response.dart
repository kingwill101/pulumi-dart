// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Antivirus scanning rules for replicating data. By default, all antivirus scanning solutions are disabled.
class const AntivirusRulesetResponse({
  /// Optional. The list of antiviruses to be used as a scanning solution for replicating data.
  final pulumi.Input<List<String>?>? avSolutions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'avSolutions': ?avSolutions};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      avSolutions: pulumi.decodeOptionalInput(
        map['avSolutions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
