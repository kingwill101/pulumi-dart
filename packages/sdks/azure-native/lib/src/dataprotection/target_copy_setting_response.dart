// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_store_info_base_response.dart';

/// Target copy settings
class const TargetCopySettingResponse({
  /// It can be CustomCopyOption or ImmediateCopyOption.
  required final pulumi.Input<dynamic> copyAfter,

  /// Info of target datastore
  required final pulumi.Input<DataStoreInfoBaseResponse> dataStore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'copyAfter': copyAfter,
      'dataStore':
          pulumi.Input.mapInputValue<
            DataStoreInfoBaseResponse,
            Map<String, dynamic>
          >(dataStore, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copyAfter: pulumi.decodeInput(map['copyAfter'], (value) => value),
      dataStore: pulumi.decodeObjectInput(
        map['dataStore'],
        DataStoreInfoBaseResponse.fromMap,
      ),
    );
  }
}
