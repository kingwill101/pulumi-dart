// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDefaultUserSettingsStudioWebPortalSettings({
  /// The Applications supported in Studio that are hidden from the Studio left navigation pane.
  final pulumi.Input<List<String>?>? hiddenAppTypes,

  /// The instance types you are hiding from the Studio user interface.
  final pulumi.Input<List<String>?>? hiddenInstanceTypes,

  /// The machine learning tools that are hidden from the Studio left navigation pane.
  final pulumi.Input<List<String>?>? hiddenMlTools,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hiddenAppTypes': ?hiddenAppTypes,
      'hiddenInstanceTypes': ?hiddenInstanceTypes,
      'hiddenMlTools': ?hiddenMlTools,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hiddenAppTypes: pulumi.decodeOptionalInput(
        map['hiddenAppTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hiddenInstanceTypes: pulumi.decodeOptionalInput(
        map['hiddenInstanceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hiddenMlTools: pulumi.decodeOptionalInput(
        map['hiddenMlTools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
