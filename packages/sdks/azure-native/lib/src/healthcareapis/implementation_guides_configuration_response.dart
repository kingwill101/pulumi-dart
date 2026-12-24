// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The settings for Implementation Guides - defining capabilities for national standards, vendor consortiums, clinical societies, etc.
class const ImplementationGuidesConfigurationResponse({
  /// If US Core Missing Data requirement is enabled.
  final pulumi.Input<bool?>? usCoreMissingData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'usCoreMissingData': ?usCoreMissingData};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      usCoreMissingData: pulumi.decodeOptionalInput(
        map['usCoreMissingData'],
        pulumi.decodeBool,
      ),
    );
  }
}
