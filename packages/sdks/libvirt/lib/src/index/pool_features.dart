// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pool_features_cow.dart';

class const PoolFeatures({
  /// Indicates whether copy-on-write (COW) is enabled for the storage pool's images.
  final pulumi.Input<PoolFeaturesCow?>? cow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cow':
          ?pulumi.Input.mapOptionalInputValue<
            PoolFeaturesCow,
            Map<String, dynamic>
          >(cow, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cow: pulumi.decodeOptionalObjectInput(
        map['cow'],
        PoolFeaturesCow.fromMap,
      ),
    );
  }
}
