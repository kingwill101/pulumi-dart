// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_administrative_unit_get_administrative_unit_args_doc}
/// Arguments for getAdministrativeUnit.
/// {@endtemplate}
/// {@macro pulumi_index_get_administrative_unit_get_administrative_unit_args_doc}
class const GetAdministrativeUnitArgs({
  /// Specifies the display name of the administrative unit.
  final pulumi.Input<String?>? displayName,

  /// Specifies the object ID of the administrative unit.
  ///
  /// &gt; One of `displayName` or `objectId` must be specified.
  final pulumi.Input<String?>? objectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'objectId': ?objectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
    );
  }
}
