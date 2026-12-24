// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDataStoreAdvancedSiteSearchConfig({
  /// If set true, automatic refresh is disabled for the DataStore.
  required final pulumi.Input<bool> disableAutomaticRefresh,

  /// If set true, initial indexing is disabled for the DataStore.
  required final pulumi.Input<bool> disableInitialIndex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableAutomaticRefresh': disableAutomaticRefresh,
      'disableInitialIndex': disableInitialIndex,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableAutomaticRefresh: pulumi.decodeInput(
        map['disableAutomaticRefresh'],
        pulumi.decodeBool,
      ),
      disableInitialIndex: pulumi.decodeInput(
        map['disableInitialIndex'],
        pulumi.decodeBool,
      ),
    );
  }
}
