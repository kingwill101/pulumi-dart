// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MLTransformParametersFindMatchesParameters({
  /// Value that is selected when tuning your transform for a balance between accuracy and cost.
  final pulumi.Input<double?>? accuracyCostTradeOff,

  /// Value to switch on or off to force the output to match the provided labels from users.
  final pulumi.Input<bool?>? enforceProvidedLabels,

  /// Value selected when tuning your transform for a balance between precision and recall.
  final pulumi.Input<double?>? precisionRecallTradeOff,

  /// Name of a column that uniquely identifies rows in the source table.
  final pulumi.Input<String?>? primaryKeyColumnName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accuracyCostTradeOff': ?accuracyCostTradeOff,
      'enforceProvidedLabels': ?enforceProvidedLabels,
      'precisionRecallTradeOff': ?precisionRecallTradeOff,
      'primaryKeyColumnName': ?primaryKeyColumnName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accuracyCostTradeOff: pulumi.decodeOptionalInput(
        map['accuracyCostTradeOff'],
        pulumi.decodeNumber,
      ),
      enforceProvidedLabels: pulumi.decodeOptionalInput(
        map['enforceProvidedLabels'],
        pulumi.decodeBool,
      ),
      precisionRecallTradeOff: pulumi.decodeOptionalInput(
        map['precisionRecallTradeOff'],
        pulumi.decodeNumber,
      ),
      primaryKeyColumnName: pulumi.decodeOptionalInput(
        map['primaryKeyColumnName'],
        pulumi.decodeString,
      ),
    );
  }
}
