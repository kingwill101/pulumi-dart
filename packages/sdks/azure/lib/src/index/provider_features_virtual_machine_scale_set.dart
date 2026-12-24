// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderFeaturesVirtualMachineScaleSet({
  final pulumi.Input<bool?>? forceDelete,
  final pulumi.Input<bool?>? reimageOnManualUpgrade,
  final pulumi.Input<bool?>? rollInstancesWhenRequired,
  final pulumi.Input<bool?>? scaleToZeroBeforeDeletion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'forceDelete': ?forceDelete,
      'reimageOnManualUpgrade': ?reimageOnManualUpgrade,
      'rollInstancesWhenRequired': ?rollInstancesWhenRequired,
      'scaleToZeroBeforeDeletion': ?scaleToZeroBeforeDeletion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forceDelete: pulumi.decodeOptionalInput(
        map['forceDelete'],
        pulumi.decodeBool,
      ),
      reimageOnManualUpgrade: pulumi.decodeOptionalInput(
        map['reimageOnManualUpgrade'],
        pulumi.decodeBool,
      ),
      rollInstancesWhenRequired: pulumi.decodeOptionalInput(
        map['rollInstancesWhenRequired'],
        pulumi.decodeBool,
      ),
      scaleToZeroBeforeDeletion: pulumi.decodeOptionalInput(
        map['scaleToZeroBeforeDeletion'],
        pulumi.decodeBool,
      ),
    );
  }
}
