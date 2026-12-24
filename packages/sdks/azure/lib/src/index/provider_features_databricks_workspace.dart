// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderFeaturesDatabricksWorkspace({
  /// When enabled, the managed resource group that contains the Unity Catalog data will be forcibly deleted when the workspace is destroyed, regardless of contents.
  final pulumi.Input<bool?>? forceDelete,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'forceDelete': ?forceDelete};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forceDelete: pulumi.decodeOptionalInput(
        map['forceDelete'],
        pulumi.decodeBool,
      ),
    );
  }
}
