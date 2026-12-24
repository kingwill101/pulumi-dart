// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details for an outcome with a SUCCESS outcome summary. LINT.IfChange
class const SuccessDetail({
  /// If a native process other than the app crashed.
  final pulumi.Input<bool?>? otherNativeCrash,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'otherNativeCrash': ?otherNativeCrash};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      otherNativeCrash: pulumi.decodeOptionalInput(
        map['otherNativeCrash'],
        pulumi.decodeBool,
      ),
    );
  }
}
