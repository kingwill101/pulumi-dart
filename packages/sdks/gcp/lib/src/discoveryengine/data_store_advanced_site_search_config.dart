// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataStoreAdvancedSiteSearchConfig({
  /// If set true, automatic refresh is disabled for the DataStore.
  final pulumi.Input<bool?>? disableAutomaticRefresh,

  /// If set true, initial indexing is disabled for the DataStore.
  final pulumi.Input<bool?>? disableInitialIndex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableAutomaticRefresh': ?disableAutomaticRefresh,
      'disableInitialIndex': ?disableInitialIndex,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableAutomaticRefresh: pulumi.decodeOptionalInput(
        map['disableAutomaticRefresh'],
        pulumi.decodeBool,
      ),
      disableInitialIndex: pulumi.decodeOptionalInput(
        map['disableInitialIndex'],
        pulumi.decodeBool,
      ),
    );
  }
}
