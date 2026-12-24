// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'update_info_response.dart';

/// Represents additional information about the state of the cluster.
class const StateInfoResponse({
  /// Describes ongoing update on the cluster when cluster state is UPDATING.
  required final pulumi.Input<UpdateInfoResponse> updateInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'updateInfo':
          pulumi.Input.mapInputValue<UpdateInfoResponse, Map<String, dynamic>>(
            updateInfo,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      updateInfo: pulumi.decodeObjectInput(
        map['updateInfo'],
        UpdateInfoResponse.fromMap,
      ),
    );
  }
}
