// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_snapshot_add_on_response.dart';

/// Definition of AddOn
class const AddOnResponse({
  /// The add-on type
  final pulumi.Input<String?>? addOnType,

  /// An object that represents additional parameters when enabling or modifying the automatic snapshot add-on
  final pulumi.Input<AutoSnapshotAddOnResponse?>? autoSnapshotAddOnRequest,

  /// Status of the Addon
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addOnType': ?addOnType,
      'autoSnapshotAddOnRequest':
          ?pulumi.Input.mapOptionalInputValue<
            AutoSnapshotAddOnResponse,
            Map<String, dynamic>
          >(autoSnapshotAddOnRequest, (value) => value.toMap()),
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addOnType: pulumi.decodeOptionalInput(
        map['addOnType'],
        pulumi.decodeString,
      ),
      autoSnapshotAddOnRequest: pulumi.decodeOptionalObjectInput(
        map['autoSnapshotAddOnRequest'],
        AutoSnapshotAddOnResponse.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
