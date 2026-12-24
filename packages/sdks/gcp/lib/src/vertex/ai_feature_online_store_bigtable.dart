// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_feature_online_store_bigtable_auto_scaling.dart';

class const AiFeatureOnlineStoreBigtable({
  /// Autoscaling config applied to Bigtable Instance.
  /// Structure is documented below.
  required final pulumi.Input<AiFeatureOnlineStoreBigtableAutoScaling>
  autoScaling,

  /// Optional. If true, enable direct access to the Bigtable instance.
  final pulumi.Input<bool?>? enableDirectBigtableAccess,

  /// The zone where the Bigtable instance will be created.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoScaling':
          pulumi.Input.mapInputValue<
            AiFeatureOnlineStoreBigtableAutoScaling,
            Map<String, dynamic>
          >(autoScaling, (value) => value.toMap()),
      'enableDirectBigtableAccess': ?enableDirectBigtableAccess,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoScaling: pulumi.decodeObjectInput(
        map['autoScaling'],
        AiFeatureOnlineStoreBigtableAutoScaling.fromMap,
      ),
      enableDirectBigtableAccess: pulumi.decodeOptionalInput(
        map['enableDirectBigtableAccess'],
        pulumi.decodeBool,
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
