// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ImageRecipeSystemsManagerAgent({
  /// Whether to remove the Systems Manager Agent after the image has been built.
  required final pulumi.Input<bool> uninstallAfterBuild,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'uninstallAfterBuild': uninstallAfterBuild};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      uninstallAfterBuild: pulumi.decodeInput(
        map['uninstallAfterBuild'],
        pulumi.decodeBool,
      ),
    );
  }
}
