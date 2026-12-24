// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Holds details about product hierarchy information.
class const HierarchyInformationResponse({
  /// Represents Model Display Name.
  final pulumi.Input<String?>? configurationIdDisplayName,

  /// Represents configuration name that uniquely identifies configuration.
  final pulumi.Input<String?>? configurationName,

  /// Represents product family name that uniquely identifies product family.
  final pulumi.Input<String?>? productFamilyName,

  /// Represents product line name that uniquely identifies product line.
  final pulumi.Input<String?>? productLineName,

  /// Represents product name that uniquely identifies product.
  final pulumi.Input<String?>? productName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationIdDisplayName': ?configurationIdDisplayName,
      'configurationName': ?configurationName,
      'productFamilyName': ?productFamilyName,
      'productLineName': ?productLineName,
      'productName': ?productName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationIdDisplayName: pulumi.decodeOptionalInput(
        map['configurationIdDisplayName'],
        pulumi.decodeString,
      ),
      configurationName: pulumi.decodeOptionalInput(
        map['configurationName'],
        pulumi.decodeString,
      ),
      productFamilyName: pulumi.decodeOptionalInput(
        map['productFamilyName'],
        pulumi.decodeString,
      ),
      productLineName: pulumi.decodeOptionalInput(
        map['productLineName'],
        pulumi.decodeString,
      ),
      productName: pulumi.decodeOptionalInput(
        map['productName'],
        pulumi.decodeString,
      ),
    );
  }
}
